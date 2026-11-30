-- EA3 - Carga del Data Mart de Jardinería.
-- Institución Universitaria Digital de Antioquia
-- Luis Miguel Guancha Ortega
-- Ingeniería en Desarrollo de Software y Datos
-- Docente: Carolina Marquez Narvaez
SET NAMES utf8mb4;
USE datamart_jardineria_ea3;
DROP PROCEDURE IF EXISTS cargar_datamart_ea3;
DELIMITER $$
CREATE PROCEDURE cargar_datamart_ea3()
BEGIN
  DECLARE v_fecha_carga DATETIME(6);
  DECLARE v_inicio DATE;
  DECLARE v_fin DATE;
  DECLARE v_fecha DATE;
  DECLARE v_marcas INT;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  SET v_fecha_carga = CURRENT_TIMESTAMP(6);
  START TRANSACTION;

  -- Reviso que Staging tenga datos de la misma carga.
  IF NOT EXISTS (SELECT 1 FROM staging_jardineria_ea3.stg_pedido) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: Staging no contiene pedidos.';
  END IF;
  SELECT COUNT(*) INTO v_marcas
  FROM (
    SELECT fecha_carga FROM staging_jardineria_ea3.stg_oficina
    UNION SELECT fecha_carga FROM staging_jardineria_ea3.stg_empleado
    UNION SELECT fecha_carga FROM staging_jardineria_ea3.stg_categoria_producto
    UNION SELECT fecha_carga FROM staging_jardineria_ea3.stg_cliente
    UNION SELECT fecha_carga FROM staging_jardineria_ea3.stg_pedido
    UNION SELECT fecha_carga FROM staging_jardineria_ea3.stg_producto
    UNION SELECT fecha_carga FROM staging_jardineria_ea3.stg_detalle_pedido
    UNION SELECT fecha_carga FROM staging_jardineria_ea3.stg_pago
  ) marcas;
  IF v_marcas <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: Staging contiene marcas de extraccion distintas.';
  END IF;

  -- Reviso las relaciones antes de cargar.
  IF EXISTS (
    SELECT 1 FROM staging_jardineria_ea3.stg_producto p
    LEFT JOIN staging_jardineria_ea3.stg_categoria_producto c
      ON c.Id_Categoria = p.Categoria
    WHERE c.Id_Categoria IS NULL
       OR NULLIF(TRIM(p.ID_producto), '') IS NULL
       OR NULLIF(TRIM(p.nombre), '') IS NULL
       OR NULLIF(TRIM(c.Desc_Categoria), '') IS NULL
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: hay productos o categorias incompletos.';
  END IF;
  IF EXISTS (
    SELECT 1 FROM staging_jardineria_ea3.stg_cliente c
    LEFT JOIN staging_jardineria_ea3.stg_empleado e
      ON e.ID_empleado = c.ID_empleado_rep_ventas
    WHERE (c.ID_empleado_rep_ventas IS NOT NULL AND e.ID_empleado IS NULL)
       OR NULLIF(TRIM(c.nombre_cliente), '') IS NULL
       OR NULLIF(TRIM(c.ciudad), '') IS NULL
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: hay clientes incompletos o representantes inexistentes.';
  END IF;
  IF EXISTS (
    SELECT 1 FROM staging_jardineria_ea3.stg_empleado e
    LEFT JOIN staging_jardineria_ea3.stg_oficina o ON o.ID_oficina = e.ID_oficina
    WHERE o.ID_oficina IS NULL OR NULLIF(TRIM(e.nombre), '') IS NULL
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: hay empleados sin nombre u oficina valida.';
  END IF;
  IF EXISTS (
    SELECT 1 FROM staging_jardineria_ea3.stg_pedido p
    LEFT JOIN staging_jardineria_ea3.stg_cliente c ON c.ID_cliente = p.ID_cliente
    WHERE c.ID_cliente IS NULL OR p.fecha_pedido IS NULL
       OR YEAR(p.fecha_pedido) < 1000 OR YEAR(p.fecha_pedido) > 9998
       OR UPPER(TRIM(p.estado)) NOT IN ('ENTREGADO', 'PENDIENTE', 'RECHAZADO')
       OR NULLIF(TRIM(p.estado), '') IS NULL
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: hay pedidos sin cliente, fecha o estado valido.';
  END IF;
  IF EXISTS (
    SELECT 1 FROM staging_jardineria_ea3.stg_detalle_pedido d
    LEFT JOIN staging_jardineria_ea3.stg_pedido p ON p.ID_pedido = d.ID_pedido
    LEFT JOIN staging_jardineria_ea3.stg_producto pr ON pr.ID_producto = d.ID_producto
    WHERE p.ID_pedido IS NULL OR pr.ID_producto IS NULL
       OR d.cantidad <= 0 OR d.precio_unidad < 0 OR d.numero_linea <= 0
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: hay detalles sin relacion, cantidad o precio valido.';
  END IF;

  -- Vacío primero los hechos y después las dimensiones.
  DELETE FROM FactVentas;
  DELETE FROM DimTiempo;
  DELETE FROM DimProducto;
  DELETE FROM DimCliente;
  DELETE FROM DimVendedor;
  DELETE FROM DimEstado;

  SELECT MAKEDATE(YEAR(MIN(fecha_pedido)), 1),
         DATE_SUB(MAKEDATE(YEAR(MAX(fecha_pedido)) + 1, 1), INTERVAL 1 DAY)
    INTO v_inicio, v_fin
  FROM staging_jardineria_ea3.stg_pedido;
  SET v_fecha = v_inicio;
  -- Creo una fila por cada día del calendario.
  WHILE v_fecha <= v_fin DO
    INSERT INTO DimTiempo
      (tiempo_key, fecha, dia, mes, nombre_mes, trimestre, semestre, anio, fecha_carga)
    SELECT YEAR(v_fecha) * 10000 + MONTH(v_fecha) * 100 + DAY(v_fecha),
           v_fecha, DAY(v_fecha), MONTH(v_fecha),
           ELT(MONTH(v_fecha), 'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
               'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre'),
           QUARTER(v_fecha), IF(MONTH(v_fecha) <= 6, 1, 2), YEAR(v_fecha), v_fecha_carga;
    SET v_fecha = DATE_ADD(v_fecha, INTERVAL 1 DAY);
  END WHILE;

  -- Cargo también los productos que no tienen ventas.
  INSERT INTO DimProducto
    (id_producto_origen, nombre_producto, id_categoria_origen, categoria,
     dimensiones, proveedor, fecha_carga)
  SELECT p.ID_producto, TRIM(p.nombre), c.Id_Categoria, TRIM(c.Desc_Categoria),
         NULLIF(TRIM(p.dimensiones), ''), NULLIF(TRIM(p.proveedor), ''), v_fecha_carga
  FROM staging_jardineria_ea3.stg_producto p
  JOIN staging_jardineria_ea3.stg_categoria_producto c ON c.Id_Categoria = p.Categoria
  ORDER BY p.ID_producto;

  INSERT INTO DimCliente
    (id_cliente_origen, nombre_cliente, ciudad, region, pais, fecha_carga)
  SELECT ID_cliente, TRIM(nombre_cliente), TRIM(ciudad), NULLIF(TRIM(region), ''),
         CASE UPPER(TRIM(pais))
           WHEN 'ESPAÑA' THEN 'España'
           WHEN 'ESPANA' THEN 'España'
           WHEN 'SPAIN' THEN 'España'
           WHEN 'EEUU' THEN 'Estados Unidos'
           WHEN 'EE.UU.' THEN 'Estados Unidos'
           WHEN 'USA' THEN 'Estados Unidos'
           WHEN 'UNITED STATES' THEN 'Estados Unidos'
           WHEN 'ESTADOS UNIDOS' THEN 'Estados Unidos'
           ELSE NULLIF(TRIM(pais), '')
         END, v_fecha_carga
  FROM staging_jardineria_ea3.stg_cliente
  ORDER BY ID_cliente;

  -- Uso la clave 0 cuando el cliente no tiene representante.
  INSERT INTO DimVendedor
    (vendedor_key, id_empleado_origen, nombre_completo, fecha_carga)
  VALUES (0, NULL, 'Sin representante', v_fecha_carga);
  INSERT INTO DimVendedor
    (vendedor_key, id_empleado_origen, nombre_completo, puesto, id_oficina_origen,
     oficina, ciudad_oficina, region_oficina, pais_oficina, fecha_carga)
  SELECT ROW_NUMBER() OVER (ORDER BY e.ID_empleado), e.ID_empleado,
         CONCAT_WS(' ', NULLIF(TRIM(e.nombre), ''), NULLIF(TRIM(e.apellido1), ''),
                        NULLIF(TRIM(e.apellido2), '')),
         NULLIF(TRIM(e.puesto), ''), o.ID_oficina, NULLIF(TRIM(o.Descripcion), ''),
         NULLIF(TRIM(o.ciudad), ''), NULLIF(TRIM(o.region), ''),
         CASE UPPER(TRIM(o.pais))
           WHEN 'ESPAÑA' THEN 'España'
           WHEN 'ESPANA' THEN 'España'
           WHEN 'SPAIN' THEN 'España'
           WHEN 'EEUU' THEN 'Estados Unidos'
           WHEN 'EE.UU.' THEN 'Estados Unidos'
           WHEN 'USA' THEN 'Estados Unidos'
           WHEN 'UNITED STATES' THEN 'Estados Unidos'
           WHEN 'ESTADOS UNIDOS' THEN 'Estados Unidos'
           ELSE NULLIF(TRIM(o.pais), '')
         END, v_fecha_carga
  FROM staging_jardineria_ea3.stg_empleado e
  JOIN staging_jardineria_ea3.stg_oficina o ON o.ID_oficina = e.ID_oficina;

  INSERT INTO DimEstado (estado, fecha_carga)
  SELECT DISTINCT
         CASE UPPER(TRIM(estado))
           WHEN 'ENTREGADO' THEN 'Entregado'
           WHEN 'PENDIENTE' THEN 'Pendiente'
           WHEN 'RECHAZADO' THEN 'Rechazado'
         END, v_fecha_carga
  FROM staging_jardineria_ea3.stg_pedido;

  INSERT INTO FactVentas
    (id_pedido, id_producto_origen, numero_linea, tiempo_key, producto_key,
     cliente_key, vendedor_key, estado_key, cantidad, precio_unitario,
     fecha_extraccion, fecha_carga)
  SELECT d.ID_pedido, d.ID_producto, d.numero_linea, t.tiempo_key, pr.producto_key,
         c.cliente_key, COALESCE(v.vendedor_key, 0), e.estado_key,
         d.cantidad, CAST(d.precio_unidad AS DECIMAL(15,2)), d.fecha_carga, v_fecha_carga
  FROM staging_jardineria_ea3.stg_detalle_pedido d
  JOIN staging_jardineria_ea3.stg_pedido p ON p.ID_pedido = d.ID_pedido
  JOIN staging_jardineria_ea3.stg_cliente co ON co.ID_cliente = p.ID_cliente
  JOIN DimTiempo t ON t.fecha = p.fecha_pedido
  JOIN DimProducto pr ON pr.id_producto_origen = d.ID_producto
  JOIN DimCliente c ON c.id_cliente_origen = p.ID_cliente
  LEFT JOIN DimVendedor v ON v.id_empleado_origen = co.ID_empleado_rep_ventas
  JOIN DimEstado e ON e.estado = CASE UPPER(TRIM(p.estado))
    WHEN 'ENTREGADO' THEN 'Entregado'
    WHEN 'PENDIENTE' THEN 'Pendiente'
    WHEN 'RECHAZADO' THEN 'Rechazado' END;

  -- Comparo los detalles, las cantidades y los importes.
  IF (SELECT COUNT(*) FROM FactVentas) <>
       (SELECT COUNT(*) FROM staging_jardineria_ea3.stg_detalle_pedido)
     OR COALESCE((SELECT SUM(cantidad) FROM FactVentas), 0) <>
       COALESCE((SELECT SUM(cantidad) FROM staging_jardineria_ea3.stg_detalle_pedido), 0)
     OR COALESCE((SELECT SUM(importe_linea) FROM FactVentas), 0) <>
       COALESCE((SELECT SUM(CAST(cantidad AS DECIMAL(10,0)) * precio_unidad)
                 FROM staging_jardineria_ea3.stg_detalle_pedido), 0) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: no coinciden detalles, unidades o importe.';
  END IF;
  IF (SELECT COUNT(*) FROM DimProducto) <>
       (SELECT COUNT(*) FROM staging_jardineria_ea3.stg_producto)
     OR (SELECT COUNT(*) FROM DimCliente) <>
       (SELECT COUNT(*) FROM staging_jardineria_ea3.stg_cliente)
     OR (SELECT COUNT(*) FROM DimVendedor) <>
       (SELECT COUNT(*) + 1 FROM staging_jardineria_ea3.stg_empleado)
     OR (SELECT COUNT(*) FROM DimTiempo) <> DATEDIFF(v_fin, v_inicio) + 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Data Mart: no coinciden los conteos de las dimensiones.';
  END IF;
  COMMIT;
END$$
DELIMITER ;
CALL cargar_datamart_ea3();
DROP PROCEDURE cargar_datamart_ea3;


SELECT 'DimTiempo' tabla, COUNT(*) filas FROM DimTiempo
UNION ALL SELECT 'DimProducto', COUNT(*) FROM DimProducto
UNION ALL SELECT 'DimCliente', COUNT(*) FROM DimCliente
UNION ALL SELECT 'DimVendedor', COUNT(*) FROM DimVendedor
UNION ALL SELECT 'DimEstado', COUNT(*) FROM DimEstado
UNION ALL SELECT 'FactVentas', COUNT(*) FROM FactVentas;

SELECT 'staging' base, COUNT(*) detalles, SUM(cantidad) unidades,
       SUM(CAST(cantidad AS DECIMAL(10,0)) * precio_unidad) importe
FROM staging_jardineria_ea3.stg_detalle_pedido
UNION ALL
SELECT 'datamart', COUNT(*), SUM(cantidad), SUM(importe_linea) FROM FactVentas;

SELECT e.estado, COUNT(*) detalles, SUM(f.cantidad) unidades,
       SUM(f.importe_linea) importe
FROM FactVentas f
JOIN DimEstado e ON e.estado_key = f.estado_key
GROUP BY e.estado ORDER BY e.estado;
