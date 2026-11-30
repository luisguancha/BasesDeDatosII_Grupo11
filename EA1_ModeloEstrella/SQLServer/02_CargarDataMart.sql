-- Carga completa de la instantánea suministrada. Reejecutable y atómica.
-- Actualiza todas las dimensiones y estados; no conserva versiones históricas.
-- Cargar solo este esquema académico dm, no mezclar con otros procesos ETL.
USE jardineria;
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
BEGIN TRY
 BEGIN TRANSACTION;
 IF EXISTS (SELECT 1 FROM dbo.detalle_pedido WHERE cantidad<=0 OR precio_unidad<0)
     THROW 50010,N'Hay cantidades o precios inválidos en la fuente.',1;
 IF EXISTS (SELECT 1 FROM dbo.detalle_pedido d
   LEFT JOIN dbo.pedido pe ON pe.ID_pedido=d.ID_pedido
   LEFT JOIN dbo.producto p ON p.ID_producto=d.ID_producto
   LEFT JOIN dbo.cliente c ON c.ID_cliente=pe.ID_cliente
   LEFT JOIN dbo.Categoria_producto ca ON ca.Id_Categoria=p.Categoria
   WHERE pe.ID_pedido IS NULL OR p.ID_producto IS NULL
      OR c.ID_cliente IS NULL OR ca.Id_Categoria IS NULL)
     THROW 50011,N'Hay detalles sin pedido, producto, cliente o categoría.',1;
 IF EXISTS (SELECT 1 FROM dbo.cliente c LEFT JOIN dbo.empleado e
   ON e.ID_empleado=c.ID_empleado_rep_ventas
   WHERE c.ID_empleado_rep_ventas IS NOT NULL AND e.ID_empleado IS NULL)
     THROW 50012,N'Hay representantes de cliente que no existen.',1;
 IF EXISTS (SELECT 1 FROM dbo.empleado e LEFT JOIN dbo.oficina o
   ON o.ID_oficina=e.ID_oficina WHERE o.ID_oficina IS NULL)
     THROW 50013,N'Hay empleados sin oficina válida.',1;
 DELETE FROM dm.FactVentas;
 DELETE FROM dm.DimTiempo;
 DELETE FROM dm.DimProducto;
 DELETE FROM dm.DimCliente;
 DELETE FROM dm.DimVendedor;
 DELETE FROM dm.DimEstado;
 DECLARE @inicio DATE=(SELECT MIN(fecha_pedido) FROM dbo.pedido);
 DECLARE @fin DATE=(SELECT MAX(fecha_pedido) FROM dbo.pedido);
 ;WITH calendario AS (
   SELECT @inicio AS fecha WHERE @inicio IS NOT NULL
   UNION ALL SELECT DATEADD(DAY,1,fecha) FROM calendario WHERE fecha<@fin
 )
 INSERT INTO dm.DimTiempo(tiempo_key,fecha,dia,mes,nombre_mes,trimestre,semestre,anio)
 SELECT YEAR(fecha)*10000+MONTH(fecha)*100+DAY(fecha),fecha,DAY(fecha),MONTH(fecha),
   CHOOSE(MONTH(fecha),N'enero',N'febrero',N'marzo',N'abril',N'mayo',N'junio',
     N'julio',N'agosto',N'septiembre',N'octubre',N'noviembre',N'diciembre'),
   DATEPART(QUARTER,fecha),CASE WHEN MONTH(fecha)<=6 THEN 1 ELSE 2 END,YEAR(fecha)
 FROM calendario OPTION (MAXRECURSION 0);
 INSERT INTO dm.DimProducto(id_producto_origen,codigo_producto,nombre_producto,
   id_categoria_origen,categoria,dimensiones,proveedor)
 SELECT p.ID_producto,p.CodigoProducto,p.nombre,ca.Id_Categoria,
   ca.Desc_Categoria,p.dimensiones,p.proveedor
 FROM dbo.producto p JOIN dbo.Categoria_producto ca ON p.Categoria=ca.Id_Categoria;
 INSERT INTO dm.DimCliente(id_cliente_origen,nombre_cliente,ciudad,region,pais)
 SELECT ID_cliente,nombre_cliente,ciudad,region,pais FROM dbo.cliente;
 SET IDENTITY_INSERT dm.DimVendedor ON;
 INSERT INTO dm.DimVendedor(vendedor_key,id_empleado_origen,nombre_completo)
 VALUES (0,0,N'Sin representante');
 SET IDENTITY_INSERT dm.DimVendedor OFF;
 INSERT INTO dm.DimVendedor(id_empleado_origen,nombre_completo,puesto,
   id_oficina_origen,oficina,ciudad_oficina,region_oficina,pais_oficina)
 SELECT e.ID_empleado,CONCAT(e.nombre,N' ',e.apellido1,
   CASE WHEN NULLIF(e.apellido2,N'') IS NULL THEN N'' ELSE N' '+e.apellido2 END),
   e.puesto,o.ID_oficina,o.Descripcion,o.ciudad,o.region,o.pais
 FROM dbo.empleado e JOIN dbo.oficina o ON e.ID_oficina=o.ID_oficina;
 INSERT INTO dm.DimEstado(estado) SELECT DISTINCT estado FROM dbo.pedido;
 INSERT INTO dm.FactVentas(id_detalle_origen,id_pedido,numero_linea,
   tiempo_key,producto_key,cliente_key,vendedor_key,estado_key,cantidad,precio_unitario)
 SELECT d.ID_detalle_pedido,pe.ID_pedido,d.numero_linea,t.tiempo_key,p.producto_key,
   c.cliente_key,COALESCE(v.vendedor_key,0),e.estado_key,d.cantidad,d.precio_unidad
 FROM dbo.detalle_pedido d
 JOIN dbo.pedido pe ON d.ID_pedido=pe.ID_pedido
 JOIN dbo.cliente co ON pe.ID_cliente=co.ID_cliente
 JOIN dm.DimTiempo t ON t.fecha=pe.fecha_pedido
 JOIN dm.DimProducto p ON p.id_producto_origen=d.ID_producto
 JOIN dm.DimCliente c ON c.id_cliente_origen=pe.ID_cliente
 LEFT JOIN dm.DimVendedor v ON v.id_empleado_origen=co.ID_empleado_rep_ventas
 JOIN dm.DimEstado e ON e.estado=pe.estado;
 IF (SELECT COUNT_BIG(*) FROM dm.FactVentas)<>(SELECT COUNT_BIG(*) FROM dbo.detalle_pedido)
     THROW 50014,N'No coinciden las cantidades de detalles y hechos.',1;
 IF COALESCE((SELECT SUM(importe_linea) FROM dm.FactVentas),0)<>
    COALESCE((SELECT SUM(CAST(CAST(cantidad AS DECIMAL(10,0))*precio_unidad AS DECIMAL(25,2))) FROM dbo.detalle_pedido),0)
     THROW 50015,N'No coincide el importe de la fuente y el modelo.',1;
 COMMIT;
 SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
END TRY
BEGIN CATCH
 IF @@TRANCOUNT>0 ROLLBACK;
 SET IDENTITY_INSERT dm.DimVendedor OFF;
 SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
 THROW;
END CATCH;
GO
SELECT N'FactVentas' tabla, COUNT(*) filas, SUM(cantidad) unidades,
 SUM(importe_linea) importe FROM dm.FactVentas;
