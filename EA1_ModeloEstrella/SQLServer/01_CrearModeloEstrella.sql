-- SQL Server 2012+. Crear una sola vez dentro de la fuente jardineria.
USE jardineria;
GO
SET XACT_ABORT ON;
BEGIN TRY
 BEGIN TRANSACTION;
 IF SCHEMA_ID(N'dm') IS NULL EXEC(N'CREATE SCHEMA dm');
 IF OBJECT_ID(N'dm.FactVentas',N'U') IS NOT NULL
     THROW 50001,N'El modelo ya existe. Para recargar sus datos use 02.',1;
 CREATE TABLE dm.DimTiempo (
 tiempo_key INT NOT NULL CONSTRAINT PK_DimTiempo PRIMARY KEY,
 fecha DATE NOT NULL CONSTRAINT UQ_DimTiempo_fecha UNIQUE,
 dia TINYINT NOT NULL,
 mes TINYINT NOT NULL,
 nombre_mes NVARCHAR(12) NOT NULL,
 trimestre TINYINT NOT NULL,
 semestre TINYINT NOT NULL,
 anio SMALLINT NOT NULL,
 CONSTRAINT CK_DimTiempo_mes CHECK (mes BETWEEN 1 AND 12),
 CONSTRAINT CK_DimTiempo_trimestre CHECK (trimestre BETWEEN 1 AND 4),
 CONSTRAINT CK_DimTiempo_semestre CHECK (semestre BETWEEN 1 AND 2)
 );
 CREATE TABLE dm.DimProducto (
 producto_key INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_DimProducto PRIMARY KEY,
 id_producto_origen INT NOT NULL CONSTRAINT UQ_DimProducto_id_producto_origen UNIQUE,
 codigo_producto NVARCHAR(15) NOT NULL,
 nombre_producto NVARCHAR(70) NOT NULL,
 id_categoria_origen INT NOT NULL,
 categoria NVARCHAR(50) NOT NULL,
 dimensiones NVARCHAR(25) NULL,
 proveedor NVARCHAR(50) NULL
 );
 CREATE TABLE dm.DimCliente (
 cliente_key INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_DimCliente PRIMARY KEY,
 id_cliente_origen INT NOT NULL CONSTRAINT UQ_DimCliente_id_cliente_origen UNIQUE,
 nombre_cliente NVARCHAR(50) NOT NULL,
 ciudad NVARCHAR(50) NOT NULL,
 region NVARCHAR(50) NULL,
 pais NVARCHAR(50) NULL
 );
 CREATE TABLE dm.DimVendedor (
 vendedor_key INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_DimVendedor PRIMARY KEY,
 id_empleado_origen INT NOT NULL CONSTRAINT UQ_DimVendedor_id_empleado_origen UNIQUE,
 nombre_completo NVARCHAR(152) NOT NULL,
 puesto NVARCHAR(50) NULL,
 id_oficina_origen INT NULL,
 oficina NVARCHAR(10) NULL,
 ciudad_oficina NVARCHAR(30) NULL,
 region_oficina NVARCHAR(50) NULL,
 pais_oficina NVARCHAR(50) NULL
 );
 CREATE TABLE dm.DimEstado (
 estado_key INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_DimEstado PRIMARY KEY,
 estado NVARCHAR(15) NOT NULL CONSTRAINT UQ_DimEstado_estado UNIQUE
 );
 CREATE TABLE dm.FactVentas (
 venta_key BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_FactVentas PRIMARY KEY,
 id_detalle_origen INT NOT NULL CONSTRAINT UQ_FactVentas_id_detalle_origen UNIQUE,
 id_pedido INT NOT NULL,
 numero_linea SMALLINT NOT NULL,
 tiempo_key INT NOT NULL,
 producto_key INT NOT NULL,
 cliente_key INT NOT NULL,
 vendedor_key INT NOT NULL,
 estado_key INT NOT NULL,
 cantidad INT NOT NULL,
 precio_unitario DECIMAL(15,2) NOT NULL,
 importe_linea AS (CAST(CAST(cantidad AS DECIMAL(10,0)) * precio_unitario AS DECIMAL(25,2))) PERSISTED,
 CONSTRAINT FK_FactVentas_DimTiempo FOREIGN KEY (tiempo_key) REFERENCES dm.DimTiempo(tiempo_key),
 CONSTRAINT FK_FactVentas_DimProducto FOREIGN KEY (producto_key) REFERENCES dm.DimProducto(producto_key),
 CONSTRAINT FK_FactVentas_DimCliente FOREIGN KEY (cliente_key) REFERENCES dm.DimCliente(cliente_key),
 CONSTRAINT FK_FactVentas_DimVendedor FOREIGN KEY (vendedor_key) REFERENCES dm.DimVendedor(vendedor_key),
 CONSTRAINT FK_FactVentas_DimEstado FOREIGN KEY (estado_key) REFERENCES dm.DimEstado(estado_key),
 CONSTRAINT CK_FactVentas_cantidad CHECK (cantidad > 0),
 CONSTRAINT CK_FactVentas_precio CHECK (precio_unitario >= 0)
 );
 CREATE INDEX IX_FactVentas_Tiempo ON dm.FactVentas(tiempo_key);
 CREATE INDEX IX_FactVentas_Producto ON dm.FactVentas(producto_key);
 CREATE INDEX IX_FactVentas_Cliente ON dm.FactVentas(cliente_key);
 CREATE INDEX IX_FactVentas_Vendedor ON dm.FactVentas(vendedor_key);
 CREATE INDEX IX_FactVentas_Estado ON dm.FactVentas(estado_key);
 COMMIT;
END TRY
BEGIN CATCH
 IF @@TRANCOUNT > 0 ROLLBACK;
 THROW;
END CATCH;
GO
CREATE VIEW dm.vwVentasEntregadas AS
 SELECT f.* FROM dm.FactVentas f
 JOIN dm.DimEstado e ON e.estado_key=f.estado_key
 WHERE e.estado=N'Entregado';
GO
