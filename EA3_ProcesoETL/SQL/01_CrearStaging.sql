-- EA3 - Grupo 11. MySQL 8.4. Ejecutar una vez para crear una base nueva.
-- La fuente de esta cadena es jardineria_ea3, copia del respaldo EA2.
-- Staging recibe todas las columnas de origen sin limpiar ni cambiar sus IDs.
-- Se mantienen las PK; se omiten FK y AUTO_INCREMENT para copiar los IDs reales.
-- fecha_carga identifica el momento de extraccion de cada lote completo.
SET NAMES utf8mb4;
CREATE DATABASE staging_jardineria_ea3
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE staging_jardineria_ea3;

CREATE TABLE stg_oficina (
  ID_oficina INT,
  Descripcion VARCHAR(10) NOT NULL,
  ciudad VARCHAR(30) NOT NULL,
  pais VARCHAR(50) NOT NULL,
  region VARCHAR(50) DEFAULT NULL,
  codigo_postal VARCHAR(10) NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  linea_direccion1 VARCHAR(50) NOT NULL,
  linea_direccion2 VARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (ID_oficina),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stg_empleado (
  ID_empleado INT  NOT NULL,
  nombre VARCHAR(50) NOT NULL,
  apellido1 VARCHAR(50) NOT NULL,
  apellido2 VARCHAR(50) DEFAULT NULL,
  extension VARCHAR(10) NOT NULL,
  email VARCHAR(100) NOT NULL,
  ID_oficina int NOT NULL,
  ID_jefe INTEGER DEFAULT NULL,
  puesto VARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (ID_empleado),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stg_categoria_producto (
  Id_Categoria INT,
  Desc_Categoria VARCHAR(50) NOT NULL,
  descripcion_texto TEXT,
  descripcion_html TEXT,
  imagen VARCHAR(256),
  PRIMARY KEY (Id_Categoria),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stg_cliente (
  ID_cliente INT  NOT NULL,
  nombre_cliente VARCHAR(50) NOT NULL,
  nombre_contacto VARCHAR(30) DEFAULT NULL,
  apellido_contacto VARCHAR(30) DEFAULT NULL,
  telefono VARCHAR(15) NOT NULL,
  fax VARCHAR(15) NOT NULL,
  linea_direccion1 VARCHAR(50) NOT NULL,
  linea_direccion2 VARCHAR(50) DEFAULT NULL,
  ciudad VARCHAR(50) NOT NULL,
  region VARCHAR(50) DEFAULT NULL,
  pais VARCHAR(50) DEFAULT NULL,
  codigo_postal VARCHAR(10) DEFAULT NULL,
  ID_empleado_rep_ventas INTEGER DEFAULT NULL,
  limite_credito NUMERIC(15,2) DEFAULT NULL,
  PRIMARY KEY (ID_cliente),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stg_pedido (
  ID_pedido INT  NOT NULL,
  fecha_pedido date NOT NULL,
  fecha_esperada date NOT NULL,
  fecha_entrega date DEFAULT NULL,
  estado VARCHAR(15) NOT NULL,
  comentarios TEXT,
  ID_cliente INTEGER NOT NULL,
  PRIMARY KEY (ID_pedido),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stg_producto (
  ID_producto VARCHAR(15) NOT NULL,
  nombre VARCHAR(70) NOT NULL,
  Categoria int NOT NULL,
  dimensiones VARCHAR(25) NULL,
  proveedor VARCHAR(50) DEFAULT NULL,
  descripcion text NULL,
  cantidad_en_stock SMALLINT NOT NULL,
  precio_venta NUMERIC(15,2) NOT NULL,
  precio_proveedor NUMERIC(15,2) DEFAULT NULL,
  PRIMARY KEY (ID_producto),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stg_detalle_pedido (
  ID_pedido INTEGER NOT NULL,
  ID_producto VARCHAR(15) NOT NULL,
  cantidad INTEGER NOT NULL,
  precio_unidad NUMERIC(15,2) NOT NULL,
  numero_linea SMALLINT NOT NULL,
  PRIMARY KEY (ID_pedido, ID_producto),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE stg_pago (
  ID_cliente INTEGER NOT NULL,
  forma_pago VARCHAR(40) NOT NULL,
  id_transaccion VARCHAR(50) NOT NULL,
  fecha_pago date NOT NULL,
  total NUMERIC(15,2) NOT NULL,
  PRIMARY KEY (ID_cliente, id_transaccion),
  fecha_carga DATETIME(6) NOT NULL
) ENGINE=InnoDB;
