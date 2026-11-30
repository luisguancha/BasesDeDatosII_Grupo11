-- EA4. Consultas de lectura sobre las copias terminadas en _ea4_calidad y _ea4_bk.
SET NAMES utf8mb4;

-- Exactitud stg_oficina faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`oficina` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE b.`ID_oficina` IS NULL;

-- Exactitud stg_oficina sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_oficina` b LEFT JOIN `jardineria_ea4_calidad`.`oficina` a ON a.`ID_oficina` <=> b.`ID_oficina` WHERE a.`ID_oficina` IS NULL;

-- Exactitud stg_oficina campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`oficina` a JOIN `staging_jardineria_ea4_calidad`.`stg_oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE NOT (BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`Descripcion` <=> BINARY b.`Descripcion` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2`);

-- Exactitud stg_empleado faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`empleado` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE b.`ID_empleado` IS NULL;

-- Exactitud stg_empleado sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_empleado` b LEFT JOIN `jardineria_ea4_calidad`.`empleado` a ON a.`ID_empleado` <=> b.`ID_empleado` WHERE a.`ID_empleado` IS NULL;

-- Exactitud stg_empleado campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`empleado` a JOIN `staging_jardineria_ea4_calidad`.`stg_empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE NOT (BINARY a.`ID_empleado` <=> BINARY b.`ID_empleado` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`apellido1` <=> BINARY b.`apellido1` AND BINARY a.`apellido2` <=> BINARY b.`apellido2` AND BINARY a.`extension` <=> BINARY b.`extension` AND BINARY a.`email` <=> BINARY b.`email` AND BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`ID_jefe` <=> BINARY b.`ID_jefe` AND BINARY a.`puesto` <=> BINARY b.`puesto`);

-- Exactitud stg_categoria_producto faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`categoria_producto` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE b.`Id_Categoria` IS NULL;

-- Exactitud stg_categoria_producto sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_categoria_producto` b LEFT JOIN `jardineria_ea4_calidad`.`categoria_producto` a ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE a.`Id_Categoria` IS NULL;

-- Exactitud stg_categoria_producto campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`categoria_producto` a JOIN `staging_jardineria_ea4_calidad`.`stg_categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE NOT (BINARY a.`Id_Categoria` <=> BINARY b.`Id_Categoria` AND BINARY a.`Desc_Categoria` <=> BINARY b.`Desc_Categoria` AND BINARY a.`descripcion_texto` <=> BINARY b.`descripcion_texto` AND BINARY a.`descripcion_html` <=> BINARY b.`descripcion_html` AND BINARY a.`imagen` <=> BINARY b.`imagen`);

-- Exactitud stg_cliente faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`cliente` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE b.`ID_cliente` IS NULL;

-- Exactitud stg_cliente sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_cliente` b LEFT JOIN `jardineria_ea4_calidad`.`cliente` a ON a.`ID_cliente` <=> b.`ID_cliente` WHERE a.`ID_cliente` IS NULL;

-- Exactitud stg_cliente campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`cliente` a JOIN `staging_jardineria_ea4_calidad`.`stg_cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`nombre_cliente` <=> BINARY b.`nombre_cliente` AND BINARY a.`nombre_contacto` <=> BINARY b.`nombre_contacto` AND BINARY a.`apellido_contacto` <=> BINARY b.`apellido_contacto` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`fax` <=> BINARY b.`fax` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`ID_empleado_rep_ventas` <=> BINARY b.`ID_empleado_rep_ventas` AND BINARY a.`limite_credito` <=> BINARY b.`limite_credito`);

-- Exactitud stg_pedido faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pedido` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE b.`ID_pedido` IS NULL;

-- Exactitud stg_pedido sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pedido` b LEFT JOIN `jardineria_ea4_calidad`.`pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` WHERE a.`ID_pedido` IS NULL;

-- Exactitud stg_pedido campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pedido` a JOIN `staging_jardineria_ea4_calidad`.`stg_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`fecha_pedido` <=> BINARY b.`fecha_pedido` AND BINARY a.`fecha_esperada` <=> BINARY b.`fecha_esperada` AND BINARY a.`fecha_entrega` <=> BINARY b.`fecha_entrega` AND BINARY a.`estado` <=> BINARY b.`estado` AND BINARY a.`comentarios` <=> BINARY b.`comentarios` AND BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente`);

-- Exactitud stg_producto faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`producto` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_producto` IS NULL;

-- Exactitud stg_producto sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_producto` b LEFT JOIN `jardineria_ea4_calidad`.`producto` a ON a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_producto` IS NULL;

-- Exactitud stg_producto campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`producto` a JOIN `staging_jardineria_ea4_calidad`.`stg_producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`Categoria` <=> BINARY b.`Categoria` AND BINARY a.`dimensiones` <=> BINARY b.`dimensiones` AND BINARY a.`proveedor` <=> BINARY b.`proveedor` AND BINARY a.`descripcion` <=> BINARY b.`descripcion` AND BINARY a.`cantidad_en_stock` <=> BINARY b.`cantidad_en_stock` AND BINARY a.`precio_venta` <=> BINARY b.`precio_venta` AND BINARY a.`precio_proveedor` <=> BINARY b.`precio_proveedor`);

-- Exactitud stg_detalle_pedido faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`detalle_pedido` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_pedido` IS NULL;

-- Exactitud stg_detalle_pedido sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` b LEFT JOIN `jardineria_ea4_calidad`.`detalle_pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_pedido` IS NULL;

-- Exactitud stg_detalle_pedido campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`detalle_pedido` a JOIN `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`cantidad` <=> BINARY b.`cantidad` AND BINARY a.`precio_unidad` <=> BINARY b.`precio_unidad` AND BINARY a.`numero_linea` <=> BINARY b.`numero_linea`);

-- Exactitud stg_pago faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pago` a LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE b.`ID_cliente` IS NULL;

-- Exactitud stg_pago sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pago` b LEFT JOIN `jardineria_ea4_calidad`.`pago` a ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE a.`ID_cliente` IS NULL;

-- Exactitud stg_pago campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pago` a JOIN `staging_jardineria_ea4_calidad`.`stg_pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`forma_pago` <=> BINARY b.`forma_pago` AND BINARY a.`id_transaccion` <=> BINARY b.`id_transaccion` AND BINARY a.`fecha_pago` <=> BINARY b.`fecha_pago` AND BINARY a.`total` <=> BINARY b.`total`);

-- Clave única jardineria_ea4_calidad.categoria_producto
SELECT COUNT(*) FROM (SELECT `Id_Categoria` FROM `jardineria_ea4_calidad`.`categoria_producto` GROUP BY `Id_Categoria` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.categoria_producto
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`categoria_producto` WHERE `Id_Categoria` IS NULL OR `Desc_Categoria` IS NULL;

-- Clave única jardineria_ea4_calidad.cliente
SELECT COUNT(*) FROM (SELECT `ID_cliente` FROM `jardineria_ea4_calidad`.`cliente` GROUP BY `ID_cliente` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.cliente
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`cliente` WHERE `ID_cliente` IS NULL OR `nombre_cliente` IS NULL OR `telefono` IS NULL OR `fax` IS NULL OR `linea_direccion1` IS NULL OR `ciudad` IS NULL;

-- Clave única jardineria_ea4_calidad.detalle_pedido
SELECT COUNT(*) FROM (SELECT `ID_pedido`,`ID_producto` FROM `jardineria_ea4_calidad`.`detalle_pedido` GROUP BY `ID_pedido`,`ID_producto` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.detalle_pedido
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`detalle_pedido` WHERE `ID_pedido` IS NULL OR `ID_producto` IS NULL OR `cantidad` IS NULL OR `precio_unidad` IS NULL OR `numero_linea` IS NULL;

-- Clave única jardineria_ea4_calidad.empleado
SELECT COUNT(*) FROM (SELECT `ID_empleado` FROM `jardineria_ea4_calidad`.`empleado` GROUP BY `ID_empleado` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.empleado
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`empleado` WHERE `ID_empleado` IS NULL OR `nombre` IS NULL OR `apellido1` IS NULL OR `extension` IS NULL OR `email` IS NULL OR `ID_oficina` IS NULL;

-- Clave única jardineria_ea4_calidad.oficina
SELECT COUNT(*) FROM (SELECT `ID_oficina` FROM `jardineria_ea4_calidad`.`oficina` GROUP BY `ID_oficina` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.oficina
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`oficina` WHERE `ID_oficina` IS NULL OR `Descripcion` IS NULL OR `ciudad` IS NULL OR `pais` IS NULL OR `codigo_postal` IS NULL OR `telefono` IS NULL OR `linea_direccion1` IS NULL;

-- Clave única jardineria_ea4_calidad.pago
SELECT COUNT(*) FROM (SELECT `ID_cliente`,`id_transaccion` FROM `jardineria_ea4_calidad`.`pago` GROUP BY `ID_cliente`,`id_transaccion` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.pago
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pago` WHERE `ID_cliente` IS NULL OR `forma_pago` IS NULL OR `id_transaccion` IS NULL OR `fecha_pago` IS NULL OR `total` IS NULL;

-- Clave única jardineria_ea4_calidad.pedido
SELECT COUNT(*) FROM (SELECT `ID_pedido` FROM `jardineria_ea4_calidad`.`pedido` GROUP BY `ID_pedido` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.pedido
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pedido` WHERE `ID_pedido` IS NULL OR `fecha_pedido` IS NULL OR `fecha_esperada` IS NULL OR `estado` IS NULL OR `ID_cliente` IS NULL;

-- Clave única jardineria_ea4_calidad.producto
SELECT COUNT(*) FROM (SELECT `ID_producto` FROM `jardineria_ea4_calidad`.`producto` GROUP BY `ID_producto` HAVING COUNT(*)>1) q;

-- Campos obligatorios jardineria_ea4_calidad.producto
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`producto` WHERE `ID_producto` IS NULL OR `nombre` IS NULL OR `Categoria` IS NULL OR `cantidad_en_stock` IS NULL OR `precio_venta` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_categoria_producto
SELECT COUNT(*) FROM (SELECT `Id_Categoria` FROM `staging_jardineria_ea4_calidad`.`stg_categoria_producto` GROUP BY `Id_Categoria` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_categoria_producto
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_categoria_producto` WHERE `Id_Categoria` IS NULL OR `Desc_Categoria` IS NULL OR `fecha_carga` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_cliente
SELECT COUNT(*) FROM (SELECT `ID_cliente` FROM `staging_jardineria_ea4_calidad`.`stg_cliente` GROUP BY `ID_cliente` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_cliente
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_cliente` WHERE `ID_cliente` IS NULL OR `nombre_cliente` IS NULL OR `telefono` IS NULL OR `fax` IS NULL OR `linea_direccion1` IS NULL OR `ciudad` IS NULL OR `fecha_carga` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_detalle_pedido
SELECT COUNT(*) FROM (SELECT `ID_pedido`,`ID_producto` FROM `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` GROUP BY `ID_pedido`,`ID_producto` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_detalle_pedido
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` WHERE `ID_pedido` IS NULL OR `ID_producto` IS NULL OR `cantidad` IS NULL OR `precio_unidad` IS NULL OR `numero_linea` IS NULL OR `fecha_carga` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_empleado
SELECT COUNT(*) FROM (SELECT `ID_empleado` FROM `staging_jardineria_ea4_calidad`.`stg_empleado` GROUP BY `ID_empleado` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_empleado
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_empleado` WHERE `ID_empleado` IS NULL OR `nombre` IS NULL OR `apellido1` IS NULL OR `extension` IS NULL OR `email` IS NULL OR `ID_oficina` IS NULL OR `fecha_carga` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_oficina
SELECT COUNT(*) FROM (SELECT `ID_oficina` FROM `staging_jardineria_ea4_calidad`.`stg_oficina` GROUP BY `ID_oficina` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_oficina
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_oficina` WHERE `ID_oficina` IS NULL OR `Descripcion` IS NULL OR `ciudad` IS NULL OR `pais` IS NULL OR `codigo_postal` IS NULL OR `telefono` IS NULL OR `linea_direccion1` IS NULL OR `fecha_carga` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_pago
SELECT COUNT(*) FROM (SELECT `ID_cliente`,`id_transaccion` FROM `staging_jardineria_ea4_calidad`.`stg_pago` GROUP BY `ID_cliente`,`id_transaccion` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_pago
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pago` WHERE `ID_cliente` IS NULL OR `forma_pago` IS NULL OR `id_transaccion` IS NULL OR `fecha_pago` IS NULL OR `total` IS NULL OR `fecha_carga` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_pedido
SELECT COUNT(*) FROM (SELECT `ID_pedido` FROM `staging_jardineria_ea4_calidad`.`stg_pedido` GROUP BY `ID_pedido` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_pedido
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pedido` WHERE `ID_pedido` IS NULL OR `fecha_pedido` IS NULL OR `fecha_esperada` IS NULL OR `estado` IS NULL OR `ID_cliente` IS NULL OR `fecha_carga` IS NULL;

-- Clave única staging_jardineria_ea4_calidad.stg_producto
SELECT COUNT(*) FROM (SELECT `ID_producto` FROM `staging_jardineria_ea4_calidad`.`stg_producto` GROUP BY `ID_producto` HAVING COUNT(*)>1) q;

-- Campos obligatorios staging_jardineria_ea4_calidad.stg_producto
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_producto` WHERE `ID_producto` IS NULL OR `nombre` IS NULL OR `Categoria` IS NULL OR `cantidad_en_stock` IS NULL OR `precio_venta` IS NULL OR `fecha_carga` IS NULL;

-- Clave única datamart_jardineria_ea4_calidad.dimcliente
SELECT COUNT(*) FROM (SELECT `cliente_key` FROM `datamart_jardineria_ea4_calidad`.`dimcliente` GROUP BY `cliente_key` HAVING COUNT(*)>1) q;

-- Campos obligatorios datamart_jardineria_ea4_calidad.dimcliente
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimcliente` WHERE `cliente_key` IS NULL OR `id_cliente_origen` IS NULL OR `nombre_cliente` IS NULL OR `ciudad` IS NULL OR `fecha_carga` IS NULL;

-- Clave única datamart_jardineria_ea4_calidad.dimestado
SELECT COUNT(*) FROM (SELECT `estado_key` FROM `datamart_jardineria_ea4_calidad`.`dimestado` GROUP BY `estado_key` HAVING COUNT(*)>1) q;

-- Campos obligatorios datamart_jardineria_ea4_calidad.dimestado
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimestado` WHERE `estado_key` IS NULL OR `estado` IS NULL OR `fecha_carga` IS NULL;

-- Clave única datamart_jardineria_ea4_calidad.dimproducto
SELECT COUNT(*) FROM (SELECT `producto_key` FROM `datamart_jardineria_ea4_calidad`.`dimproducto` GROUP BY `producto_key` HAVING COUNT(*)>1) q;

-- Campos obligatorios datamart_jardineria_ea4_calidad.dimproducto
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimproducto` WHERE `producto_key` IS NULL OR `id_producto_origen` IS NULL OR `nombre_producto` IS NULL OR `id_categoria_origen` IS NULL OR `categoria` IS NULL OR `fecha_carga` IS NULL;

-- Clave única datamart_jardineria_ea4_calidad.dimtiempo
SELECT COUNT(*) FROM (SELECT `tiempo_key` FROM `datamart_jardineria_ea4_calidad`.`dimtiempo` GROUP BY `tiempo_key` HAVING COUNT(*)>1) q;

-- Campos obligatorios datamart_jardineria_ea4_calidad.dimtiempo
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimtiempo` WHERE `tiempo_key` IS NULL OR `fecha` IS NULL OR `dia` IS NULL OR `mes` IS NULL OR `nombre_mes` IS NULL OR `trimestre` IS NULL OR `semestre` IS NULL OR `anio` IS NULL OR `fecha_carga` IS NULL;

-- Clave única datamart_jardineria_ea4_calidad.dimvendedor
SELECT COUNT(*) FROM (SELECT `vendedor_key` FROM `datamart_jardineria_ea4_calidad`.`dimvendedor` GROUP BY `vendedor_key` HAVING COUNT(*)>1) q;

-- Campos obligatorios datamart_jardineria_ea4_calidad.dimvendedor
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimvendedor` WHERE `vendedor_key` IS NULL OR `nombre_completo` IS NULL OR `fecha_carga` IS NULL;

-- Clave única datamart_jardineria_ea4_calidad.factventas
SELECT COUNT(*) FROM (SELECT `venta_key` FROM `datamart_jardineria_ea4_calidad`.`factventas` GROUP BY `venta_key` HAVING COUNT(*)>1) q;

-- Campos obligatorios datamart_jardineria_ea4_calidad.factventas
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`factventas` WHERE `venta_key` IS NULL OR `id_pedido` IS NULL OR `id_producto_origen` IS NULL OR `numero_linea` IS NULL OR `tiempo_key` IS NULL OR `producto_key` IS NULL OR `cliente_key` IS NULL OR `vendedor_key` IS NULL OR `estado_key` IS NULL OR `cantidad` IS NULL OR `precio_unitario` IS NULL OR `fecha_extraccion` IS NULL OR `fecha_carga` IS NULL;

-- Relación Staging empleado.ID_oficina
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_empleado a LEFT JOIN staging_jardineria_ea4_calidad.stg_oficina b ON a.`ID_oficina`=b.`ID_oficina` WHERE a.`ID_oficina` IS NOT NULL AND b.`ID_oficina` IS NULL;

-- Relación Staging empleado.ID_jefe
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_empleado a LEFT JOIN staging_jardineria_ea4_calidad.stg_empleado b ON a.`ID_jefe`=b.`ID_empleado` WHERE a.`ID_jefe` IS NOT NULL AND b.`ID_empleado` IS NULL;

-- Relación Staging cliente.ID_empleado_rep_ventas
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_cliente a LEFT JOIN staging_jardineria_ea4_calidad.stg_empleado b ON a.`ID_empleado_rep_ventas`=b.`ID_empleado` WHERE a.`ID_empleado_rep_ventas` IS NOT NULL AND b.`ID_empleado` IS NULL;

-- Relación Staging pedido.ID_cliente
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_pedido a LEFT JOIN staging_jardineria_ea4_calidad.stg_cliente b ON a.`ID_cliente`=b.`ID_cliente` WHERE a.`ID_cliente` IS NOT NULL AND b.`ID_cliente` IS NULL;

-- Relación Staging producto.Categoria
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_producto a LEFT JOIN staging_jardineria_ea4_calidad.stg_categoria_producto b ON a.`Categoria`=b.`Id_Categoria` WHERE a.`Categoria` IS NOT NULL AND b.`Id_Categoria` IS NULL;

-- Relación Staging detalle_pedido.ID_pedido
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_detalle_pedido a LEFT JOIN staging_jardineria_ea4_calidad.stg_pedido b ON a.`ID_pedido`=b.`ID_pedido` WHERE a.`ID_pedido` IS NOT NULL AND b.`ID_pedido` IS NULL;

-- Relación Staging detalle_pedido.ID_producto
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_detalle_pedido a LEFT JOIN staging_jardineria_ea4_calidad.stg_producto b ON a.`ID_producto`=b.`ID_producto` WHERE a.`ID_producto` IS NOT NULL AND b.`ID_producto` IS NULL;

-- Relación Staging pago.ID_cliente
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_pago a LEFT JOIN staging_jardineria_ea4_calidad.stg_cliente b ON a.`ID_cliente`=b.`ID_cliente` WHERE a.`ID_cliente` IS NOT NULL AND b.`ID_cliente` IS NULL;

-- Relación del hecho con DimTiempo
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.FactVentas f LEFT JOIN datamart_jardineria_ea4_calidad.DimTiempo d ON d.tiempo_key=f.tiempo_key WHERE d.tiempo_key IS NULL;

-- Relación del hecho con DimProducto
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.FactVentas f LEFT JOIN datamart_jardineria_ea4_calidad.DimProducto d ON d.producto_key=f.producto_key WHERE d.producto_key IS NULL;

-- Relación del hecho con DimCliente
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.FactVentas f LEFT JOIN datamart_jardineria_ea4_calidad.DimCliente d ON d.cliente_key=f.cliente_key WHERE d.cliente_key IS NULL;

-- Relación del hecho con DimVendedor
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.FactVentas f LEFT JOIN datamart_jardineria_ea4_calidad.DimVendedor d ON d.vendedor_key=f.vendedor_key WHERE d.vendedor_key IS NULL;

-- Relación del hecho con DimEstado
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.FactVentas f LEFT JOIN datamart_jardineria_ea4_calidad.DimEstado d ON d.estado_key=f.estado_key WHERE d.estado_key IS NULL;

-- Texto obligatorio stg_producto.nombre
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_producto WHERE NULLIF(TRIM(nombre),'') IS NULL;

-- Texto obligatorio stg_cliente.nombre_cliente
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_cliente WHERE NULLIF(TRIM(nombre_cliente),'') IS NULL;

-- Texto obligatorio stg_cliente.ciudad
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_cliente WHERE NULLIF(TRIM(ciudad),'') IS NULL;

-- Texto obligatorio stg_empleado.nombre
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_empleado WHERE NULLIF(TRIM(nombre),'') IS NULL;

-- Cantidades y precios válidos
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_detalle_pedido WHERE cantidad<=0 OR precio_unidad<0 OR numero_linea<=0;

-- Inventario y precios del catálogo
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_producto WHERE cantidad_en_stock<0 OR precio_venta<0 OR precio_proveedor<0;

-- Pagos no negativos
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_pago WHERE total<0;

-- Estados admitidos
SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_pedido WHERE estado IS NULL OR UPPER(TRIM(estado)) NOT IN ('ENTREGADO','PENDIENTE','RECHAZADO');

-- Staging con ocho tablas
SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='staging_jardineria_ea4_calidad' AND table_type='BASE TABLE';

-- Staging sin llaves foráneas
SELECT COUNT(*) FROM information_schema.key_column_usage WHERE table_schema='staging_jardineria_ea4_calidad' AND referenced_table_name IS NOT NULL;

-- Prefijo stg en las ocho tablas
SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='staging_jardineria_ea4_calidad' AND LEFT(table_name,4)='stg_';

-- fecha_carga obligatoria en las ocho tablas
SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='staging_jardineria_ea4_calidad' AND column_name='fecha_carga' AND is_nullable='NO';

-- Una marca de extracción por lote
SELECT COUNT(*) FROM (SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_oficina UNION SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_empleado UNION SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_categoria_producto UNION SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_cliente UNION SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_pedido UNION SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_producto UNION SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_detalle_pedido UNION SELECT fecha_carga FROM staging_jardineria_ea4_calidad.stg_pago) q;

-- Calendario continuo
SELECT DATEDIFF(MAX(fecha),MIN(fecha))+1-COUNT(*) FROM datamart_jardineria_ea4_calidad.DimTiempo;

-- Atributos del calendario
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.DimTiempo WHERE dia<>DAY(fecha) OR mes<>MONTH(fecha) OR anio<>YEAR(fecha) OR trimestre<>QUARTER(fecha) OR semestre<>CEIL(MONTH(fecha)/6);

-- Catálogo completo
SELECT (SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_producto)-(SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.DimProducto);

-- Clientes completos
SELECT (SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_cliente)-(SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.DimCliente);

-- Correspondencia de cada hecho y sus dimensiones
SELECT COUNT(*) AS correspondencias_incorrectas
      FROM jardineria_ea4_calidad.detalle_pedido d
      JOIN jardineria_ea4_calidad.pedido p ON p.ID_pedido=d.ID_pedido
      JOIN jardineria_ea4_calidad.cliente c ON c.ID_cliente=p.ID_cliente
      LEFT JOIN datamart_jardineria_ea4_calidad.FactVentas f ON f.id_pedido=d.ID_pedido AND f.id_producto_origen=d.ID_producto
      LEFT JOIN datamart_jardineria_ea4_calidad.DimTiempo t ON t.tiempo_key=f.tiempo_key
      LEFT JOIN datamart_jardineria_ea4_calidad.DimProducto pr ON pr.producto_key=f.producto_key
      LEFT JOIN datamart_jardineria_ea4_calidad.DimCliente cl ON cl.cliente_key=f.cliente_key
      LEFT JOIN datamart_jardineria_ea4_calidad.DimVendedor v ON v.vendedor_key=f.vendedor_key
      LEFT JOIN datamart_jardineria_ea4_calidad.DimEstado e ON e.estado_key=f.estado_key
      WHERE f.venta_key IS NULL OR NOT (
        f.cantidad <=> d.cantidad AND f.precio_unitario <=> d.precio_unidad
        AND f.numero_linea <=> d.numero_linea AND f.importe_linea <=> d.cantidad*d.precio_unidad
        AND t.fecha <=> p.fecha_pedido AND pr.id_producto_origen <=> d.ID_producto
        AND cl.id_cliente_origen <=> p.ID_cliente AND v.id_empleado_origen <=> c.ID_empleado_rep_ventas
        AND e.estado <=> CASE UPPER(TRIM(p.estado)) WHEN 'ENTREGADO' THEN 'Entregado'
          WHEN 'PENDIENTE' THEN 'Pendiente' WHEN 'RECHAZADO' THEN 'Rechazado' END);

-- Fechas anteriores excluidas del cálculo de duración
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.vwCalidadFechasPedido WHERE dias_entrega_validos<0;

-- Incidencias sin una fecha de entrega inventada
SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.vwCalidadFechasPedido WHERE incidencia<>'SIN_INCIDENCIA' AND fecha_entrega_validada IS NOT NULL;

-- Todos los pedidos están en la vista de calidad
SELECT (SELECT COUNT(*) FROM staging_jardineria_ea4_calidad.stg_pedido)-(SELECT COUNT(*) FROM datamart_jardineria_ea4_calidad.vwCalidadFechasPedido);

-- Respaldo categoria_producto faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`categoria_producto` a LEFT JOIN `jardineria_ea4_bk`.`categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE b.`Id_Categoria` IS NULL;

-- Respaldo categoria_producto sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`categoria_producto` b LEFT JOIN `jardineria_ea4_calidad`.`categoria_producto` a ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE a.`Id_Categoria` IS NULL;

-- Respaldo categoria_producto campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`categoria_producto` a JOIN `jardineria_ea4_bk`.`categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE NOT (BINARY a.`Id_Categoria` <=> BINARY b.`Id_Categoria` AND BINARY a.`Desc_Categoria` <=> BINARY b.`Desc_Categoria` AND BINARY a.`descripcion_texto` <=> BINARY b.`descripcion_texto` AND BINARY a.`descripcion_html` <=> BINARY b.`descripcion_html` AND BINARY a.`imagen` <=> BINARY b.`imagen`);

-- Respaldo cliente faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`cliente` a LEFT JOIN `jardineria_ea4_bk`.`cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE b.`ID_cliente` IS NULL;

-- Respaldo cliente sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`cliente` b LEFT JOIN `jardineria_ea4_calidad`.`cliente` a ON a.`ID_cliente` <=> b.`ID_cliente` WHERE a.`ID_cliente` IS NULL;

-- Respaldo cliente campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`cliente` a JOIN `jardineria_ea4_bk`.`cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`nombre_cliente` <=> BINARY b.`nombre_cliente` AND BINARY a.`nombre_contacto` <=> BINARY b.`nombre_contacto` AND BINARY a.`apellido_contacto` <=> BINARY b.`apellido_contacto` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`fax` <=> BINARY b.`fax` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`ID_empleado_rep_ventas` <=> BINARY b.`ID_empleado_rep_ventas` AND BINARY a.`limite_credito` <=> BINARY b.`limite_credito`);

-- Respaldo detalle_pedido faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`detalle_pedido` a LEFT JOIN `jardineria_ea4_bk`.`detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_pedido` IS NULL;

-- Respaldo detalle_pedido sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`detalle_pedido` b LEFT JOIN `jardineria_ea4_calidad`.`detalle_pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_pedido` IS NULL;

-- Respaldo detalle_pedido campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`detalle_pedido` a JOIN `jardineria_ea4_bk`.`detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`cantidad` <=> BINARY b.`cantidad` AND BINARY a.`precio_unidad` <=> BINARY b.`precio_unidad` AND BINARY a.`numero_linea` <=> BINARY b.`numero_linea`);

-- Respaldo empleado faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`empleado` a LEFT JOIN `jardineria_ea4_bk`.`empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE b.`ID_empleado` IS NULL;

-- Respaldo empleado sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`empleado` b LEFT JOIN `jardineria_ea4_calidad`.`empleado` a ON a.`ID_empleado` <=> b.`ID_empleado` WHERE a.`ID_empleado` IS NULL;

-- Respaldo empleado campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`empleado` a JOIN `jardineria_ea4_bk`.`empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE NOT (BINARY a.`ID_empleado` <=> BINARY b.`ID_empleado` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`apellido1` <=> BINARY b.`apellido1` AND BINARY a.`apellido2` <=> BINARY b.`apellido2` AND BINARY a.`extension` <=> BINARY b.`extension` AND BINARY a.`email` <=> BINARY b.`email` AND BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`ID_jefe` <=> BINARY b.`ID_jefe` AND BINARY a.`puesto` <=> BINARY b.`puesto`);

-- Respaldo oficina faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`oficina` a LEFT JOIN `jardineria_ea4_bk`.`oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE b.`ID_oficina` IS NULL;

-- Respaldo oficina sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`oficina` b LEFT JOIN `jardineria_ea4_calidad`.`oficina` a ON a.`ID_oficina` <=> b.`ID_oficina` WHERE a.`ID_oficina` IS NULL;

-- Respaldo oficina campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`oficina` a JOIN `jardineria_ea4_bk`.`oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE NOT (BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`Descripcion` <=> BINARY b.`Descripcion` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2`);

-- Respaldo pago faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pago` a LEFT JOIN `jardineria_ea4_bk`.`pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE b.`ID_cliente` IS NULL;

-- Respaldo pago sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`pago` b LEFT JOIN `jardineria_ea4_calidad`.`pago` a ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE a.`ID_cliente` IS NULL;

-- Respaldo pago campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pago` a JOIN `jardineria_ea4_bk`.`pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`forma_pago` <=> BINARY b.`forma_pago` AND BINARY a.`id_transaccion` <=> BINARY b.`id_transaccion` AND BINARY a.`fecha_pago` <=> BINARY b.`fecha_pago` AND BINARY a.`total` <=> BINARY b.`total`);

-- Respaldo pedido faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pedido` a LEFT JOIN `jardineria_ea4_bk`.`pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE b.`ID_pedido` IS NULL;

-- Respaldo pedido sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`pedido` b LEFT JOIN `jardineria_ea4_calidad`.`pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` WHERE a.`ID_pedido` IS NULL;

-- Respaldo pedido campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`pedido` a JOIN `jardineria_ea4_bk`.`pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`fecha_pedido` <=> BINARY b.`fecha_pedido` AND BINARY a.`fecha_esperada` <=> BINARY b.`fecha_esperada` AND BINARY a.`fecha_entrega` <=> BINARY b.`fecha_entrega` AND BINARY a.`estado` <=> BINARY b.`estado` AND BINARY a.`comentarios` <=> BINARY b.`comentarios` AND BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente`);

-- Respaldo producto faltantes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`producto` a LEFT JOIN `jardineria_ea4_bk`.`producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_producto` IS NULL;

-- Respaldo producto sobrantes
SELECT COUNT(*) FROM `jardineria_ea4_bk`.`producto` b LEFT JOIN `jardineria_ea4_calidad`.`producto` a ON a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_producto` IS NULL;

-- Respaldo producto campos diferentes
SELECT COUNT(*) FROM `jardineria_ea4_calidad`.`producto` a JOIN `jardineria_ea4_bk`.`producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`Categoria` <=> BINARY b.`Categoria` AND BINARY a.`dimensiones` <=> BINARY b.`dimensiones` AND BINARY a.`proveedor` <=> BINARY b.`proveedor` AND BINARY a.`descripcion` <=> BINARY b.`descripcion` AND BINARY a.`cantidad_en_stock` <=> BINARY b.`cantidad_en_stock` AND BINARY a.`precio_venta` <=> BINARY b.`precio_venta` AND BINARY a.`precio_proveedor` <=> BINARY b.`precio_proveedor`);

-- Respaldo stg_categoria_producto faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_categoria_producto` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE b.`Id_Categoria` IS NULL;

-- Respaldo stg_categoria_producto sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_categoria_producto` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_categoria_producto` a ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE a.`Id_Categoria` IS NULL;

-- Respaldo stg_categoria_producto campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_categoria_producto` a JOIN `staging_jardineria_ea4_bk`.`stg_categoria_producto` b ON a.`Id_Categoria` <=> b.`Id_Categoria` WHERE NOT (BINARY a.`Id_Categoria` <=> BINARY b.`Id_Categoria` AND BINARY a.`Desc_Categoria` <=> BINARY b.`Desc_Categoria` AND BINARY a.`descripcion_texto` <=> BINARY b.`descripcion_texto` AND BINARY a.`descripcion_html` <=> BINARY b.`descripcion_html` AND BINARY a.`imagen` <=> BINARY b.`imagen`);

-- Respaldo stg_cliente faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_cliente` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE b.`ID_cliente` IS NULL;

-- Respaldo stg_cliente sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_cliente` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_cliente` a ON a.`ID_cliente` <=> b.`ID_cliente` WHERE a.`ID_cliente` IS NULL;

-- Respaldo stg_cliente campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_cliente` a JOIN `staging_jardineria_ea4_bk`.`stg_cliente` b ON a.`ID_cliente` <=> b.`ID_cliente` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`nombre_cliente` <=> BINARY b.`nombre_cliente` AND BINARY a.`nombre_contacto` <=> BINARY b.`nombre_contacto` AND BINARY a.`apellido_contacto` <=> BINARY b.`apellido_contacto` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`fax` <=> BINARY b.`fax` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`ID_empleado_rep_ventas` <=> BINARY b.`ID_empleado_rep_ventas` AND BINARY a.`limite_credito` <=> BINARY b.`limite_credito`);

-- Respaldo stg_detalle_pedido faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_pedido` IS NULL;

-- Respaldo stg_detalle_pedido sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_detalle_pedido` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_pedido` IS NULL;

-- Respaldo stg_detalle_pedido campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_detalle_pedido` a JOIN `staging_jardineria_ea4_bk`.`stg_detalle_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` AND a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`cantidad` <=> BINARY b.`cantidad` AND BINARY a.`precio_unidad` <=> BINARY b.`precio_unidad` AND BINARY a.`numero_linea` <=> BINARY b.`numero_linea`);

-- Respaldo stg_empleado faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_empleado` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE b.`ID_empleado` IS NULL;

-- Respaldo stg_empleado sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_empleado` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_empleado` a ON a.`ID_empleado` <=> b.`ID_empleado` WHERE a.`ID_empleado` IS NULL;

-- Respaldo stg_empleado campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_empleado` a JOIN `staging_jardineria_ea4_bk`.`stg_empleado` b ON a.`ID_empleado` <=> b.`ID_empleado` WHERE NOT (BINARY a.`ID_empleado` <=> BINARY b.`ID_empleado` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`apellido1` <=> BINARY b.`apellido1` AND BINARY a.`apellido2` <=> BINARY b.`apellido2` AND BINARY a.`extension` <=> BINARY b.`extension` AND BINARY a.`email` <=> BINARY b.`email` AND BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`ID_jefe` <=> BINARY b.`ID_jefe` AND BINARY a.`puesto` <=> BINARY b.`puesto`);

-- Respaldo stg_oficina faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_oficina` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE b.`ID_oficina` IS NULL;

-- Respaldo stg_oficina sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_oficina` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_oficina` a ON a.`ID_oficina` <=> b.`ID_oficina` WHERE a.`ID_oficina` IS NULL;

-- Respaldo stg_oficina campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_oficina` a JOIN `staging_jardineria_ea4_bk`.`stg_oficina` b ON a.`ID_oficina` <=> b.`ID_oficina` WHERE NOT (BINARY a.`ID_oficina` <=> BINARY b.`ID_oficina` AND BINARY a.`Descripcion` <=> BINARY b.`Descripcion` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`pais` <=> BINARY b.`pais` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`codigo_postal` <=> BINARY b.`codigo_postal` AND BINARY a.`telefono` <=> BINARY b.`telefono` AND BINARY a.`linea_direccion1` <=> BINARY b.`linea_direccion1` AND BINARY a.`linea_direccion2` <=> BINARY b.`linea_direccion2`);

-- Respaldo stg_pago faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pago` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE b.`ID_cliente` IS NULL;

-- Respaldo stg_pago sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_pago` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_pago` a ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE a.`ID_cliente` IS NULL;

-- Respaldo stg_pago campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pago` a JOIN `staging_jardineria_ea4_bk`.`stg_pago` b ON a.`ID_cliente` <=> b.`ID_cliente` AND a.`id_transaccion` <=> b.`id_transaccion` WHERE NOT (BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente` AND BINARY a.`forma_pago` <=> BINARY b.`forma_pago` AND BINARY a.`id_transaccion` <=> BINARY b.`id_transaccion` AND BINARY a.`fecha_pago` <=> BINARY b.`fecha_pago` AND BINARY a.`total` <=> BINARY b.`total`);

-- Respaldo stg_pedido faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pedido` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE b.`ID_pedido` IS NULL;

-- Respaldo stg_pedido sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_pedido` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_pedido` a ON a.`ID_pedido` <=> b.`ID_pedido` WHERE a.`ID_pedido` IS NULL;

-- Respaldo stg_pedido campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_pedido` a JOIN `staging_jardineria_ea4_bk`.`stg_pedido` b ON a.`ID_pedido` <=> b.`ID_pedido` WHERE NOT (BINARY a.`ID_pedido` <=> BINARY b.`ID_pedido` AND BINARY a.`fecha_pedido` <=> BINARY b.`fecha_pedido` AND BINARY a.`fecha_esperada` <=> BINARY b.`fecha_esperada` AND BINARY a.`fecha_entrega` <=> BINARY b.`fecha_entrega` AND BINARY a.`estado` <=> BINARY b.`estado` AND BINARY a.`comentarios` <=> BINARY b.`comentarios` AND BINARY a.`ID_cliente` <=> BINARY b.`ID_cliente`);

-- Respaldo stg_producto faltantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_producto` a LEFT JOIN `staging_jardineria_ea4_bk`.`stg_producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE b.`ID_producto` IS NULL;

-- Respaldo stg_producto sobrantes
SELECT COUNT(*) FROM `staging_jardineria_ea4_bk`.`stg_producto` b LEFT JOIN `staging_jardineria_ea4_calidad`.`stg_producto` a ON a.`ID_producto` <=> b.`ID_producto` WHERE a.`ID_producto` IS NULL;

-- Respaldo stg_producto campos diferentes
SELECT COUNT(*) FROM `staging_jardineria_ea4_calidad`.`stg_producto` a JOIN `staging_jardineria_ea4_bk`.`stg_producto` b ON a.`ID_producto` <=> b.`ID_producto` WHERE NOT (BINARY a.`ID_producto` <=> BINARY b.`ID_producto` AND BINARY a.`nombre` <=> BINARY b.`nombre` AND BINARY a.`Categoria` <=> BINARY b.`Categoria` AND BINARY a.`dimensiones` <=> BINARY b.`dimensiones` AND BINARY a.`proveedor` <=> BINARY b.`proveedor` AND BINARY a.`descripcion` <=> BINARY b.`descripcion` AND BINARY a.`cantidad_en_stock` <=> BINARY b.`cantidad_en_stock` AND BINARY a.`precio_venta` <=> BINARY b.`precio_venta` AND BINARY a.`precio_proveedor` <=> BINARY b.`precio_proveedor`);

-- Respaldo dimcliente faltantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimcliente` a LEFT JOIN `datamart_jardineria_ea4_bk`.`dimcliente` b ON a.`id_cliente_origen` <=> b.`id_cliente_origen` WHERE b.`cliente_key` IS NULL;

-- Respaldo dimcliente sobrantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_bk`.`dimcliente` b LEFT JOIN `datamart_jardineria_ea4_calidad`.`dimcliente` a ON a.`id_cliente_origen` <=> b.`id_cliente_origen` WHERE a.`cliente_key` IS NULL;

-- Respaldo dimcliente campos diferentes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimcliente` a JOIN `datamart_jardineria_ea4_bk`.`dimcliente` b ON a.`id_cliente_origen` <=> b.`id_cliente_origen` WHERE NOT (BINARY a.`id_cliente_origen` <=> BINARY b.`id_cliente_origen` AND BINARY a.`nombre_cliente` <=> BINARY b.`nombre_cliente` AND BINARY a.`ciudad` <=> BINARY b.`ciudad` AND BINARY a.`region` <=> BINARY b.`region` AND BINARY a.`pais` <=> BINARY b.`pais`);

-- Respaldo dimestado faltantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimestado` a LEFT JOIN `datamart_jardineria_ea4_bk`.`dimestado` b ON a.`estado` <=> b.`estado` WHERE b.`estado_key` IS NULL;

-- Respaldo dimestado sobrantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_bk`.`dimestado` b LEFT JOIN `datamart_jardineria_ea4_calidad`.`dimestado` a ON a.`estado` <=> b.`estado` WHERE a.`estado_key` IS NULL;

-- Respaldo dimestado campos diferentes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimestado` a JOIN `datamart_jardineria_ea4_bk`.`dimestado` b ON a.`estado` <=> b.`estado` WHERE NOT (BINARY a.`estado` <=> BINARY b.`estado`);

-- Respaldo dimproducto faltantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimproducto` a LEFT JOIN `datamart_jardineria_ea4_bk`.`dimproducto` b ON a.`id_producto_origen` <=> b.`id_producto_origen` WHERE b.`producto_key` IS NULL;

-- Respaldo dimproducto sobrantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_bk`.`dimproducto` b LEFT JOIN `datamart_jardineria_ea4_calidad`.`dimproducto` a ON a.`id_producto_origen` <=> b.`id_producto_origen` WHERE a.`producto_key` IS NULL;

-- Respaldo dimproducto campos diferentes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimproducto` a JOIN `datamart_jardineria_ea4_bk`.`dimproducto` b ON a.`id_producto_origen` <=> b.`id_producto_origen` WHERE NOT (BINARY a.`id_producto_origen` <=> BINARY b.`id_producto_origen` AND BINARY a.`nombre_producto` <=> BINARY b.`nombre_producto` AND BINARY a.`id_categoria_origen` <=> BINARY b.`id_categoria_origen` AND BINARY a.`categoria` <=> BINARY b.`categoria` AND BINARY a.`dimensiones` <=> BINARY b.`dimensiones` AND BINARY a.`proveedor` <=> BINARY b.`proveedor`);

-- Respaldo dimtiempo faltantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimtiempo` a LEFT JOIN `datamart_jardineria_ea4_bk`.`dimtiempo` b ON a.`fecha` <=> b.`fecha` WHERE b.`tiempo_key` IS NULL;

-- Respaldo dimtiempo sobrantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_bk`.`dimtiempo` b LEFT JOIN `datamart_jardineria_ea4_calidad`.`dimtiempo` a ON a.`fecha` <=> b.`fecha` WHERE a.`tiempo_key` IS NULL;

-- Respaldo dimtiempo campos diferentes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimtiempo` a JOIN `datamart_jardineria_ea4_bk`.`dimtiempo` b ON a.`fecha` <=> b.`fecha` WHERE NOT (BINARY a.`tiempo_key` <=> BINARY b.`tiempo_key` AND BINARY a.`fecha` <=> BINARY b.`fecha` AND BINARY a.`dia` <=> BINARY b.`dia` AND BINARY a.`mes` <=> BINARY b.`mes` AND BINARY a.`nombre_mes` <=> BINARY b.`nombre_mes` AND BINARY a.`trimestre` <=> BINARY b.`trimestre` AND BINARY a.`semestre` <=> BINARY b.`semestre` AND BINARY a.`anio` <=> BINARY b.`anio`);

-- Respaldo dimvendedor faltantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimvendedor` a LEFT JOIN `datamart_jardineria_ea4_bk`.`dimvendedor` b ON a.`id_empleado_origen` <=> b.`id_empleado_origen` WHERE b.`vendedor_key` IS NULL;

-- Respaldo dimvendedor sobrantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_bk`.`dimvendedor` b LEFT JOIN `datamart_jardineria_ea4_calidad`.`dimvendedor` a ON a.`id_empleado_origen` <=> b.`id_empleado_origen` WHERE a.`vendedor_key` IS NULL;

-- Respaldo dimvendedor campos diferentes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`dimvendedor` a JOIN `datamart_jardineria_ea4_bk`.`dimvendedor` b ON a.`id_empleado_origen` <=> b.`id_empleado_origen` WHERE NOT (BINARY a.`id_empleado_origen` <=> BINARY b.`id_empleado_origen` AND BINARY a.`nombre_completo` <=> BINARY b.`nombre_completo` AND BINARY a.`puesto` <=> BINARY b.`puesto` AND BINARY a.`id_oficina_origen` <=> BINARY b.`id_oficina_origen` AND BINARY a.`oficina` <=> BINARY b.`oficina` AND BINARY a.`ciudad_oficina` <=> BINARY b.`ciudad_oficina` AND BINARY a.`region_oficina` <=> BINARY b.`region_oficina` AND BINARY a.`pais_oficina` <=> BINARY b.`pais_oficina`);

-- Respaldo factventas faltantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`factventas` a LEFT JOIN `datamart_jardineria_ea4_bk`.`factventas` b ON a.`id_pedido` <=> b.`id_pedido` AND a.`id_producto_origen` <=> b.`id_producto_origen` WHERE b.`venta_key` IS NULL;

-- Respaldo factventas sobrantes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_bk`.`factventas` b LEFT JOIN `datamart_jardineria_ea4_calidad`.`factventas` a ON a.`id_pedido` <=> b.`id_pedido` AND a.`id_producto_origen` <=> b.`id_producto_origen` WHERE a.`venta_key` IS NULL;

-- Respaldo factventas campos diferentes
SELECT COUNT(*) FROM `datamart_jardineria_ea4_calidad`.`factventas` a JOIN `datamart_jardineria_ea4_bk`.`factventas` b ON a.`id_pedido` <=> b.`id_pedido` AND a.`id_producto_origen` <=> b.`id_producto_origen` WHERE NOT (BINARY a.`id_pedido` <=> BINARY b.`id_pedido` AND BINARY a.`id_producto_origen` <=> BINARY b.`id_producto_origen` AND BINARY a.`numero_linea` <=> BINARY b.`numero_linea` AND BINARY a.`tiempo_key` <=> BINARY b.`tiempo_key` AND BINARY a.`cantidad` <=> BINARY b.`cantidad` AND BINARY a.`precio_unitario` <=> BINARY b.`precio_unitario` AND BINARY a.`importe_linea` <=> BINARY b.`importe_linea`);