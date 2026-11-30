"""EA4 Grupo 11. Ejecutar con Python 3 y MySQL 8.4.

Ejemplo: python 02_EjecutarPruebas.py --mysql "C:/Program Files/MySQL/MySQL Server 8.4/bin/mysql.exe" --port 3307
Si el servidor exige contraseña, usar MYSQL_PWD en el entorno o --login-path.
La prueba crea seis bases nuevas terminadas en _ea4_calidad y _ea4_bk.
Se detiene si ya existen: nunca reemplaza bases ajenas o pruebas anteriores.
Las consultas de lectura también se guardan en 03_ConsultasCalidad.sql.
Las fechas reales de ejecución quedan registradas; la fecha de portada es independiente.
"""
from pathlib import Path
from datetime import datetime, timezone
from decimal import Decimal
import argparse, csv, hashlib, json, re, shutil, subprocess, sys

ROOT=Path(__file__).resolve().parents[1]
HERE=Path(__file__).resolve().parent
RESULTS=HERE/'Resultados'
SQL=ROOT/'EA3_ProcesoETL'/'SQL'
SRC='jardineria_ea4_calidad'
STG='staging_jardineria_ea4_calidad'
DM='datamart_jardineria_ea4_calidad'
TABLES=['oficina','empleado','categoria_producto','cliente','pedido','producto','detalle_pedido','pago']
CHECKS=[]; QUERIES=[]; LOG=[]

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--mysql',default=shutil.which('mysql') or 'mysql')
parser.add_argument('--host',default='127.0.0.1')
parser.add_argument('--port',type=int,default=3307)
parser.add_argument('--user',default='root')
parser.add_argument('--login-path')
args=parser.parse_args()
FLAGS=([f'--login-path={args.login_path}'] if args.login_path else ['--no-defaults'])+['--protocol=tcp',f'--host={args.host}',f'--port={args.port}',f'--user={args.user}','--default-character-set=utf8mb4','--batch','--raw']

def sql(query,expected_error=False):
    r=subprocess.run([args.mysql,*FLAGS],input=query.encode('utf-8'),capture_output=True)
    out=r.stdout.decode('utf-8',errors='replace')
    err=r.stderr.decode('utf-8',errors='replace')
    if expected_error:
        if not r.returncode: raise AssertionError('La carga debía rechazar la anomalía')
        return err.strip()
    if r.returncode: raise RuntimeError(err)
    return out

def rows(query):
    lines=sql(query).strip().splitlines()
    if not lines:return []
    return [dict(zip(lines[0].split('\t'),line.split('\t'))) for line in lines[1:]]

def scalar(query):return next(iter(rows(query)[0].values()))

def adapt(text):
    mapping={'jardineria_ea3':SRC,'staging_jardineria_ea3':STG,'datamart_jardineria_ea3':DM}
    return re.sub(r'\b('+ '|'.join(sorted(mapping,key=len,reverse=True))+r')\b',lambda m:mapping[m[0]],text)

def run_script(name):
    output=sql(adapt((SQL/name).read_text(encoding='utf-8-sig')))
    LOG.append(name+'\n'+output)

def check(name,query,expected=0,category='Integridad'):
    QUERIES.append('-- '+name+'\n'+query.rstrip(';')+';')
    actual=scalar(query)
    ok=Decimal(actual)==Decimal(str(expected))
    CHECKS.append({'prueba':name,'categoria':category,'esperado':str(expected),'obtenido':actual,'resultado':'CORRECTO' if ok else 'REVISAR'})
    if not ok:raise AssertionError(CHECKS[-1])
    return actual

def metadata(db,table):
    cols=[r['COLUMN_NAME'] for r in rows(f"SELECT COLUMN_NAME FROM information_schema.columns WHERE TABLE_SCHEMA='{db}' AND TABLE_NAME='{table}' ORDER BY ORDINAL_POSITION")]
    keys=[r['COLUMN_NAME'] for r in rows(f"SELECT COLUMN_NAME FROM information_schema.key_column_usage WHERE TABLE_SCHEMA='{db}' AND TABLE_NAME='{table}' AND CONSTRAINT_NAME='PRIMARY' ORDER BY ORDINAL_POSITION")]
    return cols,keys

def compare(db1,t1,db2,t2,category='Exactitud'):
    cols,keys=metadata(db1,t1)
    assert keys,'Cada tabla debe tener clave primaria'
    identity=keys[0]
    if category=='Respaldo':
        natural={'dimtiempo':['fecha'],'dimproducto':['id_producto_origen'],'dimcliente':['id_cliente_origen'],'dimvendedor':['id_empleado_origen'],'dimestado':['estado'],'factventas':['id_pedido','id_producto_origen']}
        keys=natural.get(t1.lower(),keys)
        ignore={'fecha_carga','fecha_extraccion'}
        if t1.lower().startswith('dim'):ignore.update({'producto_key','cliente_key','vendedor_key','estado_key'})
        if t1.lower()=='factventas':ignore.update({'venta_key','producto_key','cliente_key','vendedor_key','estado_key'})
        cols=[c for c in cols if c not in ignore]
    on=' AND '.join(f'a.`{c}` <=> b.`{c}`' for c in keys)
    eq=' AND '.join(f'BINARY a.`{c}` <=> BINARY b.`{c}`' for c in cols)
    check(f'{category} {t2} faltantes',f'SELECT COUNT(*) FROM `{db1}`.`{t1}` a LEFT JOIN `{db2}`.`{t2}` b ON {on} WHERE b.`{identity}` IS NULL',category=category)
    check(f'{category} {t2} sobrantes',f'SELECT COUNT(*) FROM `{db2}`.`{t2}` b LEFT JOIN `{db1}`.`{t1}` a ON {on} WHERE a.`{identity}` IS NULL',category=category)
    check(f'{category} {t2} campos diferentes',f'SELECT COUNT(*) FROM `{db1}`.`{t1}` a JOIN `{db2}`.`{t2}` b ON {on} WHERE NOT ({eq})',category=category)
    return {'tabla':t2,'filas':int(scalar(f'SELECT COUNT(*) FROM `{db2}`.`{t2}`'))}

SNAPSHOT=f'''SELECT f.id_pedido,f.id_producto_origen,f.numero_linea,t.fecha,
 p.nombre_producto,p.categoria,c.id_cliente_origen,c.nombre_cliente,c.ciudad,c.region,c.pais,
 v.id_empleado_origen,v.nombre_completo,v.oficina,e.estado,f.cantidad,f.precio_unitario,f.importe_linea
 FROM {DM}.FactVentas f JOIN {DM}.DimTiempo t ON t.tiempo_key=f.tiempo_key
 JOIN {DM}.DimProducto p ON p.producto_key=f.producto_key
 JOIN {DM}.DimCliente c ON c.cliente_key=f.cliente_key
 JOIN {DM}.DimVendedor v ON v.vendedor_key=f.vendedor_key
 JOIN {DM}.DimEstado e ON e.estado_key=f.estado_key ORDER BY f.id_pedido,f.id_producto_origen'''
def fingerprint():return hashlib.sha256(sql(SNAPSHOT).encode()).hexdigest()

def main():
    RESULTS.mkdir(parents=True,exist_ok=True)
    start=datetime.now(timezone.utc).isoformat()
    bkmap={name:name.replace('_ea4_calidad','_ea4_bk') for name in [SRC,STG,DM]}
    for name in [SRC,STG,DM,*bkmap.values()]:
        if scalar(f"SELECT COUNT(*) FROM information_schema.schemata WHERE schema_name='{name}'")!='0':
            raise RuntimeError('La base ya existe; se conserva sin cambios: '+name)
    motor=rows('SELECT VERSION() version,@@port puerto,@@character_set_server codificacion')[0]
    for name in ['00_Origen_Jardineria.sql','01_CrearStaging.sql','02_CargarStaging.sql','03_CrearDataMart.sql','04_CargarDataMart.sql']:run_script(name)
    staging=[compare(SRC,t,STG,'stg_'+t) for t in TABLES]
    for db in [SRC,STG,DM]:
        for r in rows(f"SELECT TABLE_NAME FROM information_schema.tables WHERE TABLE_SCHEMA='{db}' AND TABLE_TYPE='BASE TABLE'"):
            table=r['TABLE_NAME']; cols,keys=metadata(db,table)
            group=','.join('`'+k+'`' for k in keys)
            check(f'Clave única {db}.{table}',f'SELECT COUNT(*) FROM (SELECT {group} FROM `{db}`.`{table}` GROUP BY {group} HAVING COUNT(*)>1) q',category='Unicidad')
            required=[c['COLUMN_NAME'] for c in rows(f"SELECT COLUMN_NAME FROM information_schema.columns WHERE TABLE_SCHEMA='{db}' AND TABLE_NAME='{table}' AND IS_NULLABLE='NO'")]
            condition=' OR '.join(f'`{c}` IS NULL' for c in required)
            check(f'Campos obligatorios {db}.{table}',f'SELECT COUNT(*) FROM `{db}`.`{table}` WHERE {condition}',category='Completitud')
    relations=[('empleado','ID_oficina','oficina','ID_oficina'),('empleado','ID_jefe','empleado','ID_empleado'),('cliente','ID_empleado_rep_ventas','empleado','ID_empleado'),('pedido','ID_cliente','cliente','ID_cliente'),('producto','Categoria','categoria_producto','Id_Categoria'),('detalle_pedido','ID_pedido','pedido','ID_pedido'),('detalle_pedido','ID_producto','producto','ID_producto'),('pago','ID_cliente','cliente','ID_cliente')]
    for a,col,b,key in relations:
        check(f'Relación Staging {a}.{col}',f'SELECT COUNT(*) FROM {STG}.stg_{a} a LEFT JOIN {STG}.stg_{b} b ON a.`{col}`=b.`{key}` WHERE a.`{col}` IS NOT NULL AND b.`{key}` IS NULL')
    for table,key in [('DimTiempo','tiempo_key'),('DimProducto','producto_key'),('DimCliente','cliente_key'),('DimVendedor','vendedor_key'),('DimEstado','estado_key')]:
        check('Relación del hecho con '+table,f'SELECT COUNT(*) FROM {DM}.FactVentas f LEFT JOIN {DM}.{table} d ON d.{key}=f.{key} WHERE d.{key} IS NULL')
    for table,column in [('stg_producto','nombre'),('stg_cliente','nombre_cliente'),('stg_cliente','ciudad'),('stg_empleado','nombre')]:
        check(f'Texto obligatorio {table}.{column}',f"SELECT COUNT(*) FROM {STG}.{table} WHERE NULLIF(TRIM({column}),'') IS NULL",category='Completitud')
    check('Cantidades y precios válidos',f'SELECT COUNT(*) FROM {STG}.stg_detalle_pedido WHERE cantidad<=0 OR precio_unidad<0 OR numero_linea<=0',category='Validez')
    check('Inventario y precios del catálogo',f'SELECT COUNT(*) FROM {STG}.stg_producto WHERE cantidad_en_stock<0 OR precio_venta<0 OR precio_proveedor<0',category='Validez')
    check('Pagos no negativos',f'SELECT COUNT(*) FROM {STG}.stg_pago WHERE total<0',category='Validez')
    check('Estados admitidos',f"SELECT COUNT(*) FROM {STG}.stg_pedido WHERE estado IS NULL OR UPPER(TRIM(estado)) NOT IN ('ENTREGADO','PENDIENTE','RECHAZADO')",category='Validez')
    check('Staging con ocho tablas',f"SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='{STG}' AND table_type='BASE TABLE'",8,'Estructura')
    check('Staging sin llaves foráneas',f"SELECT COUNT(*) FROM information_schema.key_column_usage WHERE table_schema='{STG}' AND referenced_table_name IS NOT NULL",0,'Estructura')
    check('Prefijo stg en las ocho tablas',f"SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='{STG}' AND LEFT(table_name,4)='stg_'",8,'Estructura')
    check('fecha_carga obligatoria en las ocho tablas',f"SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='{STG}' AND column_name='fecha_carga' AND is_nullable='NO'",8,'Estructura')
    marks=' UNION '.join(f'SELECT fecha_carga FROM {STG}.stg_{t}' for t in TABLES)
    check('Una marca de extracción por lote',f'SELECT COUNT(*) FROM ({marks}) q',1,'Trazabilidad')
    check('Calendario continuo',f'SELECT DATEDIFF(MAX(fecha),MIN(fecha))+1-COUNT(*) FROM {DM}.DimTiempo',category='Validez')
    check('Atributos del calendario',f'SELECT COUNT(*) FROM {DM}.DimTiempo WHERE dia<>DAY(fecha) OR mes<>MONTH(fecha) OR anio<>YEAR(fecha) OR trimestre<>QUARTER(fecha) OR semestre<>CEIL(MONTH(fecha)/6)',category='Validez')
    check('Catálogo completo',f'SELECT (SELECT COUNT(*) FROM {STG}.stg_producto)-(SELECT COUNT(*) FROM {DM}.DimProducto)',category='Completitud')
    check('Clientes completos',f'SELECT (SELECT COUNT(*) FROM {STG}.stg_cliente)-(SELECT COUNT(*) FROM {DM}.DimCliente)',category='Completitud')
    validation=adapt((SQL/'05_ValidarProceso.sql').read_text(encoding='utf-8-sig'))
    fact=re.search(r'SELECT COUNT\(\*\) AS correspondencias_incorrectas.*?;',validation,re.S)[0]
    check('Correspondencia de cada hecho y sus dimensiones',fact,category='Exactitud')
    totals=rows(f"SELECT 'origen' etapa,COUNT(*) detalles,SUM(cantidad) unidades,SUM(cantidad*precio_unidad) importe FROM {SRC}.detalle_pedido UNION ALL SELECT 'staging',COUNT(*),SUM(cantidad),SUM(cantidad*precio_unidad) FROM {STG}.stg_detalle_pedido UNION ALL SELECT 'datamart',COUNT(*),SUM(cantidad),SUM(importe_linea) FROM {DM}.FactVentas")
    assert len({(r['detalles'],r['unidades'],r['importe']) for r in totals})==1
    CHECKS.append({'prueba':'Conteos, unidades e importe en las tres etapas','categoria':'Conciliación','esperado':'Iguales','obtenido':str(totals[0]['detalles'])+' detalles','resultado':'CORRECTO'})
    # Las fechas dudosas se aíslan sin inventar una fecha de entrega.
    treatment=adapt((HERE/'01_TratamientoFechas.sql').read_text(encoding='utf-8'))
    sql(treatment)
    incidents=rows(f"SELECT id_pedido,fecha_pedido,fecha_entrega_original,fecha_entrega_validada,incidencia FROM {DM}.vwCalidadFechasPedido WHERE incidencia<>'SIN_INCIDENCIA' ORDER BY id_pedido")
    check('Fechas anteriores excluidas del cálculo de duración',f'SELECT COUNT(*) FROM {DM}.vwCalidadFechasPedido WHERE dias_entrega_validos<0',category='Tratamiento')
    check('Incidencias sin una fecha de entrega inventada',f"SELECT COUNT(*) FROM {DM}.vwCalidadFechasPedido WHERE incidencia<>'SIN_INCIDENCIA' AND fecha_entrega_validada IS NOT NULL",category='Tratamiento')
    check('Todos los pedidos están en la vista de calidad',f'SELECT (SELECT COUNT(*) FROM {STG}.stg_pedido)-(SELECT COUNT(*) FROM {DM}.vwCalidadFechasPedido)',category='Tratamiento')
    observaciones=rows(f"SELECT (SELECT COUNT(*) FROM {SRC}.producto p WHERE NOT EXISTS(SELECT 1 FROM {SRC}.detalle_pedido d WHERE d.ID_producto=p.ID_producto)) productos_sin_ventas,(SELECT COUNT(*) FROM {SRC}.pedido p WHERE NOT EXISTS(SELECT 1 FROM {SRC}.detalle_pedido d WHERE d.ID_pedido=p.ID_pedido)) pedidos_sin_detalle")
    before=fingerprint()
    for name in ['02_CargarStaging.sql','04_CargarDataMart.sql']:run_script(name)
    after=fingerprint(); assert before==after
    CHECKS.append({'prueba':'Recarga conserva datos de negocio sin duplicarlos','categoria':'Recarga','esperado':before,'obtenido':after,'resultado':'CORRECTO'})
    create=adapt((SQL/'04_CargarDataMart.sql').read_text(encoding='utf-8-sig').split('CALL cargar_datamart_ea3();')[0]);sql(create)
    errors=[]
    cases=[('Producto inexistente',f"UPDATE {STG}.stg_detalle_pedido SET ID_producto='__EA4_ERROR__' LIMIT 1",'detalles sin relacion'),('Cantidad negativa',f'UPDATE {STG}.stg_detalle_pedido SET cantidad=-1 LIMIT 1','detalles sin relacion'),('Cliente sin nombre',f"UPDATE {STG}.stg_cliente SET nombre_cliente='' LIMIT 1",'clientes incompletos'),('Estado desconocido',f"UPDATE {STG}.stg_pedido SET estado='Desconocido' LIMIT 1",'estado valido'),('Lote mezclado',f'UPDATE {STG}.stg_oficina SET fecha_carga=fecha_carga+INTERVAL 1 SECOND LIMIT 1','marcas de extraccion')]
    for title,mutation,expected in cases:
        sql(mutation)
        try:
            message=sql(f'CALL {DM}.cargar_datamart_ea3();',expected_error=True)
            assert expected in message and fingerprint()==after,(title,message)
            errors.append({'prueba':title,'rechazada':True,'datamart_conservado':True,'mensaje_mysql':message})
            CHECKS.append({'prueba':'Error controlado '+title,'categoria':'Protección de carga','esperado':'Rechazo y Data Mart intacto','obtenido':'Rechazo y Data Mart intacto','resultado':'CORRECTO'})
        finally:run_script('02_CargarStaging.sql')
    run_script('04_CargarDataMart.sql')
    assert fingerprint()==before
    backup_results=[]
    for old,new in [('jardineria_ea3',SRC),('staging_jardineria_ea3',STG),('datamart_jardineria_ea3',DM)]:
        path=ROOT/'EA3_ProcesoETL'/'BK'/f'BK_{old}.sql'
        text=adapt(path.read_text(encoding='utf-8-sig'))
        text=re.sub(r'\b('+ '|'.join(sorted(bkmap,key=len,reverse=True))+r')\b',lambda m:bkmap[m[0]],text)
        sql(text)
        tables=rows(f"SELECT TABLE_NAME FROM information_schema.tables WHERE table_schema='{new}' AND table_type='BASE TABLE'")
        for table in tables:compare(new,table['TABLE_NAME'],bkmap[new],table['TABLE_NAME'],'Respaldo')
        backup_results.append({'respaldo':path.name,'tablas_verificadas':len(tables),'sha256':hashlib.sha256(path.read_bytes()).hexdigest()})
    restored_hash=hashlib.sha256(sql(SNAPSHOT.replace(DM,bkmap[DM])).encode()).hexdigest()
    assert restored_hash==before
    CHECKS.append({'prueba':'Hechos restaurados con todas las dimensiones de negocio','categoria':'Respaldo','esperado':before,'obtenido':restored_hash,'resultado':'CORRECTO'})
    # El respaldo conserva los valores anteriores de auditoría. Se comparan filas
    # sin las marcas de carga para no confundir restauración con una recarga nueva.
    (RESULTS/'SalidaValidacionEA3.txt').write_text(sql(validation),encoding='utf-8')
    (RESULTS/'SalidaAnalisisVentas.txt').write_text(sql(adapt((SQL/'06_ConsultasAnalisis.sql').read_text(encoding='utf-8-sig'))),encoding='utf-8')
    result={'inicio_utc':start,'fin_utc':datetime.now(timezone.utc).isoformat(),'motor':motor,'bases_prueba':[SRC,STG,DM],'controles_automatizados':len(CHECKS),'correctos':sum(c['resultado']=='CORRECTO' for c in CHECKS),'staging':staging,'totales':totals,'huella_antes_recarga':before,'huella_despues_recarga':after,'errores_controlados':errors,'respaldos':backup_results,'incidencias_fecha':incidents,'observaciones':observaciones,'tratamiento_fechas':'Se conservan las fechas originales; las no confiables se exponen como NULL con incidencia y no intervienen en dias_entrega_validos. La corrección de la fuente requiere fechas confirmadas.','alcance':'Se ejecutó la cadena MySQL de EA3 y sus respaldos. EA1 SQL Server y EA2 se conservan como entregas históricas; no se afirma haberlas ejecutado en este motor.','controles':CHECKS}
    (RESULTS/'ResultadosCalidad.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    with (RESULTS/'ControlesCalidad.csv').open('w',encoding='utf-8-sig',newline='') as f:
        w=csv.DictWriter(f,fieldnames=['prueba','categoria','esperado','obtenido','resultado']);w.writeheader();w.writerows(CHECKS)
    with (RESULTS/'IncidenciasFechas.csv').open('w',encoding='utf-8-sig',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(incidents[0]) if incidents else ['id_pedido']);w.writeheader();w.writerows(incidents)
    (RESULTS/'EjecucionSQL.txt').write_text('\n'.join(LOG),encoding='utf-8')
    (HERE/'03_ConsultasCalidad.sql').write_text('-- EA4. Consultas de lectura sobre las copias terminadas en _ea4_calidad y _ea4_bk.\nSET NAMES utf8mb4;\n\n'+'\n\n'.join(QUERIES),encoding='utf-8')
    print(json.dumps({k:result[k] for k in ['motor','controles_automatizados','correctos','totales','incidencias_fecha']},ensure_ascii=True,indent=2))

if __name__=='__main__':main()
