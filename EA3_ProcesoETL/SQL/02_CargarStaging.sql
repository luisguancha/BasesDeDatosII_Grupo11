-- EA3 - Extracción y carga completa a Staging. MySQL 8.4.
-- Ejecutar después de 00 (origen) y 01 (estructura).
-- TRUNCATE confirma cambios por sí mismo: se vacían las ocho tablas antes
-- de abrir la transacción de INSERT. Si falla la copia, queda Staging vacío
-- y puede ejecutarse otra vez; el origen permanece intacto.
-- Cada INSERT usa columnas explícitas y la misma fecha_carga para todo el lote.
SET NAMES utf8mb4;
USE staging_jardineria_ea3;
DROP PROCEDURE IF EXISTS cargar_staging_ea3;
DELIMITER $$
CREATE PROCEDURE cargar_staging_ea3()
BEGIN
  DECLARE v_fecha_carga DATETIME(6);
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
  SET v_fecha_carga = CURRENT_TIMESTAMP(6);
  TRUNCATE TABLE stg_oficina;
  TRUNCATE TABLE stg_empleado;
  TRUNCATE TABLE stg_categoria_producto;
  TRUNCATE TABLE stg_cliente;
  TRUNCATE TABLE stg_pedido;
  TRUNCATE TABLE stg_producto;
  TRUNCATE TABLE stg_detalle_pedido;
  TRUNCATE TABLE stg_pago;

  START TRANSACTION;

  INSERT INTO stg_oficina (`ID_oficina`, `Descripcion`, `ciudad`, `pais`, `region`, `codigo_postal`, `telefono`, `linea_direccion1`, `linea_direccion2`, fecha_carga)
  SELECT `ID_oficina`, `Descripcion`, `ciudad`, `pais`, `region`, `codigo_postal`, `telefono`, `linea_direccion1`, `linea_direccion2`, v_fecha_carga
  FROM jardineria_ea3.`oficina`;

  INSERT INTO stg_empleado (`ID_empleado`, `nombre`, `apellido1`, `apellido2`, `extension`, `email`, `ID_oficina`, `ID_jefe`, `puesto`, fecha_carga)
  SELECT `ID_empleado`, `nombre`, `apellido1`, `apellido2`, `extension`, `email`, `ID_oficina`, `ID_jefe`, `puesto`, v_fecha_carga
  FROM jardineria_ea3.`empleado`;

  INSERT INTO stg_categoria_producto (`Id_Categoria`, `Desc_Categoria`, `descripcion_texto`, `descripcion_html`, `imagen`, fecha_carga)
  SELECT `Id_Categoria`, `Desc_Categoria`, `descripcion_texto`, `descripcion_html`, `imagen`, v_fecha_carga
  FROM jardineria_ea3.`categoria_producto`;

  INSERT INTO stg_cliente (`ID_cliente`, `nombre_cliente`, `nombre_contacto`, `apellido_contacto`, `telefono`, `fax`, `linea_direccion1`, `linea_direccion2`, `ciudad`, `region`, `pais`, `codigo_postal`, `ID_empleado_rep_ventas`, `limite_credito`, fecha_carga)
  SELECT `ID_cliente`, `nombre_cliente`, `nombre_contacto`, `apellido_contacto`, `telefono`, `fax`, `linea_direccion1`, `linea_direccion2`, `ciudad`, `region`, `pais`, `codigo_postal`, `ID_empleado_rep_ventas`, `limite_credito`, v_fecha_carga
  FROM jardineria_ea3.`cliente`;

  INSERT INTO stg_pedido (`ID_pedido`, `fecha_pedido`, `fecha_esperada`, `fecha_entrega`, `estado`, `comentarios`, `ID_cliente`, fecha_carga)
  SELECT `ID_pedido`, `fecha_pedido`, `fecha_esperada`, `fecha_entrega`, `estado`, `comentarios`, `ID_cliente`, v_fecha_carga
  FROM jardineria_ea3.`pedido`;

  INSERT INTO stg_producto (`ID_producto`, `nombre`, `Categoria`, `dimensiones`, `proveedor`, `descripcion`, `cantidad_en_stock`, `precio_venta`, `precio_proveedor`, fecha_carga)
  SELECT `ID_producto`, `nombre`, `Categoria`, `dimensiones`, `proveedor`, `descripcion`, `cantidad_en_stock`, `precio_venta`, `precio_proveedor`, v_fecha_carga
  FROM jardineria_ea3.`producto`;

  INSERT INTO stg_detalle_pedido (`ID_pedido`, `ID_producto`, `cantidad`, `precio_unidad`, `numero_linea`, fecha_carga)
  SELECT `ID_pedido`, `ID_producto`, `cantidad`, `precio_unidad`, `numero_linea`, v_fecha_carga
  FROM jardineria_ea3.`detalle_pedido`;

  INSERT INTO stg_pago (`ID_cliente`, `forma_pago`, `id_transaccion`, `fecha_pago`, `total`, fecha_carga)
  SELECT `ID_cliente`, `forma_pago`, `id_transaccion`, `fecha_pago`, `total`, v_fecha_carga
  FROM jardineria_ea3.`pago`;

  IF (SELECT COUNT(*) FROM stg_oficina) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`oficina`) OR
    (SELECT COUNT(*) FROM stg_empleado) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`empleado`) OR
    (SELECT COUNT(*) FROM stg_categoria_producto) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`categoria_producto`) OR
    (SELECT COUNT(*) FROM stg_cliente) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`cliente`) OR
    (SELECT COUNT(*) FROM stg_pedido) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`pedido`) OR
    (SELECT COUNT(*) FROM stg_producto) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`producto`) OR
    (SELECT COUNT(*) FROM stg_detalle_pedido) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`detalle_pedido`) OR
    (SELECT COUNT(*) FROM stg_pago) <>
      (SELECT COUNT(*) FROM jardineria_ea3.`pago`) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Staging: no coinciden los conteos de origen y destino.';
  END IF;
  COMMIT;
END$$
DELIMITER ;
CALL cargar_staging_ea3();
DROP PROCEDURE cargar_staging_ea3;

-- Deben coincidir los ocho conteos y la misma marca de carga.
SELECT 'oficina' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`oficina`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_oficina
UNION ALL
SELECT 'empleado' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`empleado`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_empleado
UNION ALL
SELECT 'categoria_producto' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`categoria_producto`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_categoria_producto
UNION ALL
SELECT 'cliente' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`cliente`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_cliente
UNION ALL
SELECT 'pedido' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`pedido`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_pedido
UNION ALL
SELECT 'producto' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`producto`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_producto
UNION ALL
SELECT 'detalle_pedido' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`detalle_pedido`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_detalle_pedido
UNION ALL
SELECT 'pago' tabla, (SELECT COUNT(*) FROM jardineria_ea3.`pago`) origen, COUNT(*) staging, MIN(fecha_carga) fecha_carga_min, MAX(fecha_carga) fecha_carga_max FROM stg_pago;
-- Control de medidas, sin relacionar los pagos con los detalles.
SELECT 'origen' base, COUNT(*) detalles, SUM(cantidad) unidades,
       SUM(CAST(cantidad AS DECIMAL(10,0)) * precio_unidad) importe
FROM jardineria_ea3.detalle_pedido
UNION ALL
SELECT 'staging', COUNT(*), SUM(cantidad),
       SUM(CAST(cantidad AS DECIMAL(10,0)) * precio_unidad)
FROM stg_detalle_pedido;
