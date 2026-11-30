-- EA3 - Comprobaciones de lectura. Las diferencias deben dar cero.
SET NAMES utf8mb4;

SELECT 'stg_oficina' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`oficina`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_oficina`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`oficina` a LEFT JOIN `staging_jardineria_ea3`.`stg_oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE b.`ID_oficina` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_oficina` b LEFT JOIN `jardineria_ea3`.`oficina` a ON a.`ID_oficina` <=> b.`ID_oficina` WHERE a.`ID_oficina` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`oficina` a JOIN `staging_jardineria_ea3`.`stg_oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE NOT (BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`Descripcion` <=> BINARY b.`Descripcion` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2`)) diferentes;

SELECT 'stg_empleado' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`empleado`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_empleado`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`empleado` a LEFT JOIN `staging_jardineria_ea3`.`stg_empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE b.`ID_empleado` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_empleado` b LEFT JOIN `jardineria_ea3`.`empleado` a ON a.`ID_empleado` <=> b.`ID_empleado` WHERE a.`ID_empleado` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`empleado` a JOIN `staging_jardineria_ea3`.`stg_empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE NOT (BINARY a.`ID_empleado` <=> BINARY b.`ID_empleado` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`apellido1` <=> BINARY b.`apellido1` AND BINARY a.`apellido2` <=> BINARY b.`apellido2` AND BINARY a.`extension` <=> BINARY b.`extension` AND BINARY a.`email` <=> BINARY b.`email` AND BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`ID_jefe` <=> BINARY b.`ID_jefe` AND BINARY a.`puesto` <=> BINARY b.`puesto`)) diferentes;

SELECT 'stg_categoria_producto' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`categoria_producto`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_categoria_producto`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`categoria_producto` a LEFT JOIN `staging_jardineria_ea3`.`stg_categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE b.`Id_Categoria` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_categoria_producto` b LEFT JOIN `jardineria_ea3`.`categoria_producto` a ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE a.`Id_Categoria` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`categoria_producto` a JOIN `staging_jardineria_ea3`.`stg_categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE NOT (BINARY a.`Id_Categoria` <=> BINARY b.`Id_Categoria` AND BINARY a.`Desc_Categoria` <=> BINARY b.`Desc_Categoria` AND BINARY a.`descripcion_texto` <=> BINARY b.`descripcion_texto` AND BINARY a.`descripcion_html` <=> BINARY b.`descripcion_html` AND BINARY a.`imagen` <=> BINARY b.`imagen`)) diferentes;

SELECT 'stg_cliente' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`cliente`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_cliente`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`cliente` a LEFT JOIN `staging_jardineria_ea3`.`stg_cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE b.`ID_cliente` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_cliente` b LEFT JOIN `jardineria_ea3`.`cliente` a ON a.`ID_cliente` <=> b.`ID_cliente` WHERE a.`ID_cliente` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`cliente` a JOIN `staging_jardineria_ea3`.`stg_cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`nombre_cliente` <=> BINARY b.`nombre_cliente` AND BINARY a.`nombre_contacto` <=> BINARY b.`nombre_contacto` AND BINARY a.`apellido_contacto` <=> BINARY b.`apellido_contacto` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`fax` <=> BINARY b.`fax` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`ID_empleado_rep_ventas` <=> BINARY b.`ID_empleado_rep_ventas` AND BINARY a.`limite_credito` <=> BINARY b.`limite_credito`)) diferentes;

SELECT 'stg_pedido' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`pedido`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_pedido`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`pedido` a LEFT JOIN `staging_jardineria_ea3`.`stg_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE b.`ID_pedido` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_pedido` b LEFT JOIN `jardineria_ea3`.`pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` WHERE a.`ID_pedido` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`pedido` a JOIN `staging_jardineria_ea3`.`stg_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`fecha_pedido` <=> BINARY b.`fecha_pedido` AND BINARY a.`fecha_esperada` <=> BINARY b.`fecha_esperada` AND BINARY a.`fecha_entrega` <=> BINARY b.`fecha_entrega` AND BINARY a.`estado` <=> BINARY b.`estado` AND BINARY a.`comentarios` <=> BINARY b.`comentarios` AND BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente`)) diferentes;

SELECT 'stg_producto' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`producto`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_producto`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`producto` a LEFT JOIN `staging_jardineria_ea3`.`stg_producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_producto` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_producto` b LEFT JOIN `jardineria_ea3`.`producto` a ON a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_producto` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`producto` a JOIN `staging_jardineria_ea3`.`stg_producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`Categoria` <=> BINARY b.`Categoria` AND BINARY a.`dimensiones` <=> BINARY b.`dimensiones` AND BINARY a.`proveedor` <=> BINARY b.`proveedor` AND BINARY a.`descripcion` <=> BINARY b.`descripcion` AND BINARY a.`cantidad_en_stock` <=> BINARY b.`cantidad_en_stock` AND BINARY a.`precio_venta` <=> BINARY b.`precio_venta` AND BINARY a.`precio_proveedor` <=> BINARY b.`precio_proveedor`)) diferentes;

SELECT 'stg_detalle_pedido' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`detalle_pedido`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_detalle_pedido`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`detalle_pedido` a LEFT JOIN `staging_jardineria_ea3`.`stg_detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_pedido` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_detalle_pedido` b LEFT JOIN `jardineria_ea3`.`detalle_pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_pedido` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`detalle_pedido` a JOIN `staging_jardineria_ea3`.`stg_detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`cantidad` <=> BINARY b.`cantidad` AND BINARY a.`precio_unidad` <=> BINARY b.`precio_unidad` AND BINARY a.`numero_linea` <=> BINARY b.`numero_linea`)) diferentes;

SELECT 'stg_pago' AS tabla,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`pago`) origen,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_pago`) destino,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`pago` a LEFT JOIN `staging_jardineria_ea3`.`stg_pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE b.`ID_cliente` IS NULL) faltantes,
       (SELECT COUNT(*) FROM `staging_jardineria_ea3`.`stg_pago` b LEFT JOIN `jardineria_ea3`.`pago` a ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE a.`ID_cliente` IS NULL) sobrantes,
       (SELECT COUNT(*) FROM `jardineria_ea3`.`pago` a JOIN `staging_jardineria_ea3`.`stg_pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`forma_pago` <=> BINARY b.`forma_pago` AND BINARY a.`id_transaccion` <=> BINARY b.`id_transaccion` AND BINARY a.`fecha_pago` <=> BINARY b.`fecha_pago` AND BINARY a.`total` <=> BINARY b.`total`)) diferentes;

SELECT COUNT(*) AS correspondencias_incorrectas
      FROM jardineria_ea3.detalle_pedido d
      JOIN jardineria_ea3.pedido p ON p.ID_pedido=d.ID_pedido
      JOIN jardineria_ea3.cliente c ON c.ID_cliente=p.ID_cliente
      LEFT JOIN datamart_jardineria_ea3.FactVentas f ON f.id_pedido=d.ID_pedido AND f.id_producto_origen=d.ID_producto
      LEFT JOIN datamart_jardineria_ea3.DimTiempo t ON t.tiempo_key=f.tiempo_key
      LEFT JOIN datamart_jardineria_ea3.DimProducto pr ON pr.producto_key=f.producto_key
      LEFT JOIN datamart_jardineria_ea3.DimCliente cl ON cl.cliente_key=f.cliente_key
      LEFT JOIN datamart_jardineria_ea3.DimVendedor v ON v.vendedor_key=f.vendedor_key
      LEFT JOIN datamart_jardineria_ea3.DimEstado e ON e.estado_key=f.estado_key
      WHERE f.venta_key IS NULL OR NOT (
        f.cantidad <=> d.cantidad AND f.precio_unitario <=> d.precio_unidad
        AND f.numero_linea <=> d.numero_linea AND f.importe_linea <=> d.cantidad*d.precio_unidad
        AND t.fecha <=> p.fecha_pedido AND pr.id_producto_origen <=> d.ID_producto
        AND cl.id_cliente_origen <=> p.ID_cliente AND v.id_empleado_origen <=> c.ID_empleado_rep_ventas
        AND e.estado <=> CASE UPPER(TRIM(p.estado)) WHEN 'ENTREGADO' THEN 'Entregado'
          WHEN 'PENDIENTE' THEN 'Pendiente' WHEN 'RECHAZADO' THEN 'Rechazado' END);

SELECT COUNT(*) AS hechos_huerfanos FROM datamart_jardineria_ea3.FactVentas f
      LEFT JOIN datamart_jardineria_ea3.DimTiempo t ON t.tiempo_key=f.tiempo_key
      LEFT JOIN datamart_jardineria_ea3.DimProducto p ON p.producto_key=f.producto_key
      LEFT JOIN datamart_jardineria_ea3.DimCliente c ON c.cliente_key=f.cliente_key
      LEFT JOIN datamart_jardineria_ea3.DimVendedor v ON v.vendedor_key=f.vendedor_key
      LEFT JOIN datamart_jardineria_ea3.DimEstado e ON e.estado_key=f.estado_key
      WHERE t.tiempo_key IS NULL OR p.producto_key IS NULL OR c.cliente_key IS NULL
        OR v.vendedor_key IS NULL OR e.estado_key IS NULL;

SELECT
      (SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='staging_jardineria_ea3' AND table_type='BASE TABLE') tablas_staging,
      (SELECT COUNT(*) FROM information_schema.key_column_usage WHERE table_schema='staging_jardineria_ea3' AND referenced_table_name IS NOT NULL) fk_staging,
      (SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='staging_jardineria_ea3' AND column_name='fecha_carga' AND is_nullable='NO') tablas_fecha_carga,
      (SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='staging_jardineria_ea3' AND table_name LIKE 'stg\_%') tablas_prefijo,
      (SELECT COUNT(*) FROM information_schema.key_column_usage WHERE table_schema='datamart_jardineria_ea3' AND referenced_table_name IS NOT NULL) fk_datamart;

SELECT 'DimTiempo' tabla,COUNT(*) filas FROM datamart_jardineria_ea3.DimTiempo
      UNION ALL SELECT 'DimProducto',COUNT(*) FROM datamart_jardineria_ea3.DimProducto
      UNION ALL SELECT 'DimCliente',COUNT(*) FROM datamart_jardineria_ea3.DimCliente
      UNION ALL SELECT 'DimVendedor',COUNT(*) FROM datamart_jardineria_ea3.DimVendedor
      UNION ALL SELECT 'DimEstado',COUNT(*) FROM datamart_jardineria_ea3.DimEstado
      UNION ALL SELECT 'FactVentas',COUNT(*) FROM datamart_jardineria_ea3.FactVentas;

SELECT 'origen' etapa,COUNT(*) detalles,SUM(cantidad) unidades,SUM(cantidad*precio_unidad) importe FROM jardineria_ea3.detalle_pedido
      UNION ALL SELECT 'staging',COUNT(*),SUM(cantidad),SUM(cantidad*precio_unidad) FROM staging_jardineria_ea3.stg_detalle_pedido
      UNION ALL SELECT 'datamart',COUNT(*),SUM(cantidad),SUM(importe_linea) FROM datamart_jardineria_ea3.FactVentas;

SELECT e.estado,COUNT(*) detalles,COUNT(DISTINCT f.id_pedido) pedidos_con_detalle,SUM(f.cantidad) unidades,SUM(f.importe_linea) importe
      FROM datamart_jardineria_ea3.FactVentas f JOIN datamart_jardineria_ea3.DimEstado e ON e.estado_key=f.estado_key GROUP BY e.estado ORDER BY e.estado;

SELECT
      (SELECT COUNT(*) FROM jardineria_ea3.pedido p WHERE NOT EXISTS(SELECT 1 FROM jardineria_ea3.detalle_pedido d WHERE d.ID_pedido=p.ID_pedido)) pedidos_sin_detalle,
      (SELECT COUNT(*) FROM jardineria_ea3.pedido WHERE estado='Entregado' AND fecha_entrega IS NULL) entregados_sin_fecha,
      (SELECT COUNT(*) FROM jardineria_ea3.pedido WHERE fecha_entrega<fecha_pedido) entregas_anteriores,
      (SELECT COUNT(*) FROM jardineria_ea3.cliente WHERE ID_empleado_rep_ventas IS NULL) clientes_sin_representante,
      (SELECT COUNT(*) FROM datamart_jardineria_ea3.FactVentas WHERE vendedor_key=0) hechos_vendedor_cero,
      (SELECT COUNT(*) FROM jardineria_ea3.producto p WHERE NOT EXISTS (SELECT 1 FROM jardineria_ea3.detalle_pedido d WHERE d.ID_producto=p.ID_producto)) productos_sin_detalle;

SELECT
      (SELECT COUNT(*) FROM jardineria_ea3.cliente WHERE BINARY pais IN (BINARY 'USA',BINARY 'EEUU',BINARY 'EE.UU.',BINARY 'UNITED STATES',BINARY 'SPAIN',BINARY 'ESPANA')) clientes_pais_normalizado,
      (SELECT COUNT(*) FROM jardineria_ea3.oficina WHERE BINARY pais IN (BINARY 'USA',BINARY 'EEUU',BINARY 'EE.UU.',BINARY 'UNITED STATES',BINARY 'SPAIN',BINARY 'ESPANA')) oficinas_pais_normalizado,
      (SELECT COUNT(*) FROM datamart_jardineria_ea3.DimProducto WHERE proveedor IS NULL) productos_proveedor_nulo,
      (SELECT MIN(fecha) FROM datamart_jardineria_ea3.DimTiempo) calendario_inicio,
      (SELECT MAX(fecha) FROM datamart_jardineria_ea3.DimTiempo) calendario_fin;