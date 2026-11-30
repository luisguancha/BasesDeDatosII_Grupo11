-- EA3 - Data Mart de ventas. MySQL 8.4. Crear una vez en una base nueva.
-- Cinco dimensiones: tiempo, producto, cliente, vendedor y estado.
-- Categoria se incluye en producto; oficina se incluye en vendedor.
-- El grano del hecho es un producto dentro de un pedido de la fuente EA2.
-- Se conserva (id_pedido, id_producto_origen); EA2 no tiene ID_detalle_pedido.
SET NAMES utf8mb4;
CREATE DATABASE datamart_jardineria_ea3
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE datamart_jardineria_ea3;

CREATE TABLE DimTiempo (
  tiempo_key INT NOT NULL,
  fecha DATE NOT NULL,
  dia TINYINT UNSIGNED NOT NULL,
  mes TINYINT UNSIGNED NOT NULL,
  nombre_mes VARCHAR(12) NOT NULL,
  trimestre TINYINT UNSIGNED NOT NULL,
  semestre TINYINT UNSIGNED NOT NULL,
  anio SMALLINT UNSIGNED NOT NULL,
  fecha_carga DATETIME(6) NOT NULL,
  PRIMARY KEY (tiempo_key),
  CONSTRAINT uq_tiempo_fecha UNIQUE (fecha),
  CONSTRAINT ck_tiempo_dia CHECK (dia BETWEEN 1 AND 31),
  CONSTRAINT ck_tiempo_mes CHECK (mes BETWEEN 1 AND 12),
  CONSTRAINT ck_tiempo_trimestre CHECK (trimestre BETWEEN 1 AND 4),
  CONSTRAINT ck_tiempo_semestre CHECK (semestre BETWEEN 1 AND 2),
  CONSTRAINT ck_tiempo_clave CHECK (
    tiempo_key = YEAR(fecha) * 10000 + MONTH(fecha) * 100 + DAY(fecha))
) ENGINE=InnoDB;

CREATE TABLE DimProducto (
  producto_key INT NOT NULL AUTO_INCREMENT,
  id_producto_origen VARCHAR(15) NOT NULL,
  nombre_producto VARCHAR(70) NOT NULL,
  id_categoria_origen INT NOT NULL,
  categoria VARCHAR(50) NOT NULL,
  dimensiones VARCHAR(25) NULL,
  proveedor VARCHAR(50) NULL,
  fecha_carga DATETIME(6) NOT NULL,
  PRIMARY KEY (producto_key),
  CONSTRAINT uq_producto_origen UNIQUE (id_producto_origen),
  CONSTRAINT ck_producto_codigo CHECK (CHAR_LENGTH(TRIM(id_producto_origen)) > 0),
  CONSTRAINT ck_producto_nombre CHECK (CHAR_LENGTH(TRIM(nombre_producto)) > 0),
  CONSTRAINT ck_producto_categoria CHECK (CHAR_LENGTH(TRIM(categoria)) > 0)
) ENGINE=InnoDB;

CREATE TABLE DimCliente (
  cliente_key INT NOT NULL AUTO_INCREMENT,
  id_cliente_origen INT NOT NULL,
  nombre_cliente VARCHAR(50) NOT NULL,
  ciudad VARCHAR(50) NOT NULL,
  region VARCHAR(50) NULL,
  pais VARCHAR(50) NULL,
  fecha_carga DATETIME(6) NOT NULL,
  PRIMARY KEY (cliente_key),
  CONSTRAINT uq_cliente_origen UNIQUE (id_cliente_origen),
  CONSTRAINT ck_cliente_nombre CHECK (CHAR_LENGTH(TRIM(nombre_cliente)) > 0),
  CONSTRAINT ck_cliente_ciudad CHECK (CHAR_LENGTH(TRIM(ciudad)) > 0)
) ENGINE=InnoDB;

CREATE TABLE DimVendedor (
  -- Se asigna una clave al cargar, sin AUTO_INCREMENT: 0 queda reservado.
  vendedor_key INT NOT NULL,
  id_empleado_origen INT NULL,
  nombre_completo VARCHAR(152) NOT NULL,
  puesto VARCHAR(50) NULL,
  id_oficina_origen INT NULL,
  oficina VARCHAR(10) NULL,
  ciudad_oficina VARCHAR(30) NULL,
  region_oficina VARCHAR(50) NULL,
  pais_oficina VARCHAR(50) NULL,
  fecha_carga DATETIME(6) NOT NULL,
  PRIMARY KEY (vendedor_key),
  CONSTRAINT uq_vendedor_origen UNIQUE (id_empleado_origen),
  CONSTRAINT ck_vendedor_clave CHECK (vendedor_key >= 0),
  CONSTRAINT ck_vendedor_desconocido CHECK (
    (vendedor_key = 0 AND id_empleado_origen IS NULL)
    OR (vendedor_key > 0 AND id_empleado_origen IS NOT NULL)),
  CONSTRAINT ck_vendedor_nombre CHECK (CHAR_LENGTH(TRIM(nombre_completo)) > 0)
) ENGINE=InnoDB;

CREATE TABLE DimEstado (
  estado_key INT NOT NULL AUTO_INCREMENT,
  estado VARCHAR(15) NOT NULL,
  fecha_carga DATETIME(6) NOT NULL,
  PRIMARY KEY (estado_key),
  CONSTRAINT uq_estado UNIQUE (estado),
  CONSTRAINT ck_estado CHECK (estado IN ('Entregado', 'Pendiente', 'Rechazado'))
) ENGINE=InnoDB;

CREATE TABLE FactVentas (
  venta_key BIGINT NOT NULL AUTO_INCREMENT,
  id_pedido INT NOT NULL,
  id_producto_origen VARCHAR(15) NOT NULL,
  numero_linea SMALLINT NOT NULL,
  tiempo_key INT NOT NULL,
  producto_key INT NOT NULL,
  cliente_key INT NOT NULL,
  vendedor_key INT NOT NULL,
  estado_key INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(15,2) NOT NULL,
  importe_linea DECIMAL(25,2) GENERATED ALWAYS AS
    (CAST(cantidad AS DECIMAL(10,0)) * precio_unitario) STORED,
  fecha_extraccion DATETIME(6) NOT NULL,
  fecha_carga DATETIME(6) NOT NULL,
  PRIMARY KEY (venta_key),
  CONSTRAINT uq_venta_origen UNIQUE (id_pedido, id_producto_origen),
  CONSTRAINT fk_venta_tiempo FOREIGN KEY (tiempo_key) REFERENCES DimTiempo (tiempo_key),
  CONSTRAINT fk_venta_producto FOREIGN KEY (producto_key) REFERENCES DimProducto (producto_key),
  CONSTRAINT fk_venta_cliente FOREIGN KEY (cliente_key) REFERENCES DimCliente (cliente_key),
  CONSTRAINT fk_venta_vendedor FOREIGN KEY (vendedor_key) REFERENCES DimVendedor (vendedor_key),
  CONSTRAINT fk_venta_estado FOREIGN KEY (estado_key) REFERENCES DimEstado (estado_key),
  CONSTRAINT ck_venta_pedido CHECK (id_pedido > 0),
  CONSTRAINT ck_venta_cantidad CHECK (cantidad > 0),
  CONSTRAINT ck_venta_precio CHECK (precio_unitario >= 0),
  CONSTRAINT ck_venta_linea CHECK (numero_linea > 0)
) ENGINE=InnoDB;

-- Los tres estados se conservan en el hecho. Esta vista filtra Entregado.
-- Entregado describe el pedido; no demuestra que un pago ya se haya cobrado.
CREATE VIEW vwVentasEntregadas AS
SELECT f.*
FROM FactVentas f
JOIN DimEstado e ON e.estado_key = f.estado_key
WHERE e.estado = 'Entregado';
