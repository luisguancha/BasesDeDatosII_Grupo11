-- Evidencia de aprendizaje 2: traslado completo de Jardineria a Staging.
-- Motor: MySQL 8.x. Ejecutar una sola vez sobre las ocho tablas destino vacias.
-- Requiere jardineria cargada con la fuente EA2 corregida y la estructura de 01.
-- Se conservan todas las columnas, codigos y registros, incluidos valores NULL.
-- Si aparece un error, detener la ejecucion y usar ROLLBACK en la misma conexion.
-- El cliente debe interrumpirse ante errores para no confirmar una carga parcial.

SET NAMES utf8mb4;
USE staging_jardineria;

START TRANSACTION;

-- 1. Traslado completo de oficina.
INSERT INTO `staging_jardineria`.`oficina` (
  ID_oficina, Descripcion, ciudad, pais, region, codigo_postal, telefono, linea_direccion1,
  linea_direccion2
)
SELECT
  ID_oficina, Descripcion, ciudad, pais, region, codigo_postal, telefono, linea_direccion1,
  linea_direccion2
FROM `jardineria`.`oficina`;

-- 2. Traslado completo de empleado.
-- En esta fuente los jefes tienen un ID_empleado menor que sus subordinados.
INSERT INTO `staging_jardineria`.`empleado` (
  ID_empleado, nombre, apellido1, apellido2, extension, email, ID_oficina, ID_jefe, puesto
)
SELECT
  ID_empleado, nombre, apellido1, apellido2, extension, email, ID_oficina, ID_jefe, puesto
FROM `jardineria`.`empleado`
ORDER BY ID_empleado;

-- 3. Traslado completo de Categoria_producto.
INSERT INTO `staging_jardineria`.`Categoria_producto` (
  Id_Categoria, Desc_Categoria, descripcion_texto, descripcion_html, imagen
)
SELECT
  Id_Categoria, Desc_Categoria, descripcion_texto, descripcion_html, imagen
FROM `jardineria`.`Categoria_producto`;

-- 4. Traslado completo de cliente.
INSERT INTO `staging_jardineria`.`cliente` (
  ID_cliente, nombre_cliente, nombre_contacto, apellido_contacto, telefono, fax,
  linea_direccion1, linea_direccion2, ciudad, region, pais, codigo_postal,
  ID_empleado_rep_ventas, limite_credito
)
SELECT
  ID_cliente, nombre_cliente, nombre_contacto, apellido_contacto, telefono, fax,
  linea_direccion1, linea_direccion2, ciudad, region, pais, codigo_postal,
  ID_empleado_rep_ventas, limite_credito
FROM `jardineria`.`cliente`;

-- 5. Traslado completo de pedido.
INSERT INTO `staging_jardineria`.`pedido` (
  ID_pedido, fecha_pedido, fecha_esperada, fecha_entrega, estado, comentarios, ID_cliente
)
SELECT
  ID_pedido, fecha_pedido, fecha_esperada, fecha_entrega, estado, comentarios, ID_cliente
FROM `jardineria`.`pedido`;

-- 6. Traslado completo de producto.
INSERT INTO `staging_jardineria`.`producto` (
  ID_producto, nombre, Categoria, dimensiones, proveedor, descripcion, cantidad_en_stock,
  precio_venta, precio_proveedor
)
SELECT
  ID_producto, nombre, Categoria, dimensiones, proveedor, descripcion, cantidad_en_stock,
  precio_venta, precio_proveedor
FROM `jardineria`.`producto`;

-- 7. Traslado completo de detalle_pedido.
INSERT INTO `staging_jardineria`.`detalle_pedido` (
  ID_pedido, ID_producto, cantidad, precio_unidad, numero_linea
)
SELECT
  ID_pedido, ID_producto, cantidad, precio_unidad, numero_linea
FROM `jardineria`.`detalle_pedido`;

-- 8. Traslado completo de pago.
INSERT INTO `staging_jardineria`.`pago` (
  ID_cliente, forma_pago, id_transaccion, fecha_pago, total
)
SELECT
  ID_cliente, forma_pago, id_transaccion, fecha_pago, total
FROM `jardineria`.`pago`;

COMMIT;
