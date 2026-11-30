-- SQL Server 2012 o superior. Ejecutar solo para crear la fuente desde cero.
-- Conserva los 8 conjuntos de datos del archivo entregado.
-- No elimina ni sobrescribe una base existente. Si ya tiene jardineria, use 01.
SET NOCOUNT ON;
IF DB_ID(N'jardineria') IS NOT NULL
    THROW 50000, N'La base jardineria ya existe. No se modificó. Revísela y continúe con 01 si corresponde.', 1;
EXEC(N'CREATE DATABASE jardineria');
EXEC(N'USE jardineria;
SET XACT_ABORT ON;
BEGIN TRANSACTION;
CREATE TABLE oficina (
  ID_oficina int identity(1,1), 
  Descripcion NVARCHAR(10) NOT NULL,
  ciudad NVARCHAR(30) NOT NULL,
  pais NVARCHAR(50) NOT NULL,
  region NVARCHAR(50) DEFAULT NULL,
  codigo_postal NVARCHAR(10) NOT NULL,
  telefono NVARCHAR(20) NOT NULL,
  linea_direccion1 NVARCHAR(50) NOT NULL,
  linea_direccion2 NVARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (ID_oficina)
);

CREATE TABLE empleado (
  ID_empleado INT identity(1,1) NOT NULL,
  nombre NVARCHAR(50) NOT NULL,
  apellido1 NVARCHAR(50) NOT NULL,
  apellido2 NVARCHAR(50) DEFAULT NULL,
  extension NVARCHAR(10) NOT NULL,
  email NVARCHAR(100) NOT NULL,
  ID_oficina int NOT NULL,
  ID_jefe INTEGER DEFAULT NULL,
  puesto NVARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (ID_empleado),
  FOREIGN KEY (ID_oficina) REFERENCES oficina (ID_oficina),
  FOREIGN KEY (ID_jefe) REFERENCES empleado (ID_empleado)
);

CREATE TABLE Categoria_producto (
  Id_Categoria int identity(1,1),
  Desc_Categoria NVARCHAR(50) NOT NULL,
  descripcion_texto NVARCHAR(MAX),
  descripcion_html NVARCHAR(MAX),
  imagen NVARCHAR(256),
  PRIMARY KEY (Id_Categoria)
);

CREATE TABLE cliente (
  ID_cliente INTEGER identity(1,1) NOT NULL,
  nombre_cliente NVARCHAR(50) NOT NULL,
  nombre_contacto NVARCHAR(30) DEFAULT NULL,
  apellido_contacto NVARCHAR(30) DEFAULT NULL,
  telefono NVARCHAR(15) NOT NULL,
  fax NVARCHAR(15) NOT NULL,
  linea_direccion1 NVARCHAR(50) NOT NULL,
  linea_direccion2 NVARCHAR(50) DEFAULT NULL,
  ciudad NVARCHAR(50) NOT NULL,
  region NVARCHAR(50) DEFAULT NULL,
  pais NVARCHAR(50) DEFAULT NULL,
  codigo_postal NVARCHAR(10) DEFAULT NULL,
  ID_empleado_rep_ventas INTEGER DEFAULT NULL,
  limite_credito NUMERIC(15,2) DEFAULT NULL,
  PRIMARY KEY (ID_cliente),
  FOREIGN KEY (ID_empleado_rep_ventas) REFERENCES empleado (ID_empleado)
);

CREATE TABLE pedido (
  ID_pedido INTEGER identity(1,1) NOT NULL,
  fecha_pedido date NOT NULL,
  fecha_esperada date NOT NULL,
  fecha_entrega date DEFAULT NULL,
  estado NVARCHAR(15) NOT NULL,
  comentarios NVARCHAR(MAX),
  ID_cliente INTEGER NOT NULL,
  PRIMARY KEY (ID_pedido),
  FOREIGN KEY (ID_cliente) REFERENCES cliente (ID_cliente)
);

CREATE TABLE producto (
  ID_producto INTEGER identity(1,1) NOT NULL,
  CodigoProducto NVARCHAR(15) NOT NULL,
  nombre NVARCHAR(70) NOT NULL,
  Categoria int NOT NULL,
  dimensiones NVARCHAR(25) NULL,
  proveedor NVARCHAR(50) DEFAULT NULL,
  descripcion NVARCHAR(MAX) NULL,
  cantidad_en_stock SMALLINT NOT NULL,
  precio_venta NUMERIC(15,2) NOT NULL,
  precio_proveedor NUMERIC(15,2) DEFAULT NULL,
  PRIMARY KEY (ID_producto),
  FOREIGN KEY (Categoria) REFERENCES Categoria_producto (Id_Categoria)
);

CREATE TABLE detalle_pedido (
  ID_detalle_pedido INTEGER identity(1,1) NOT NULL,
  ID_pedido INTEGER NOT NULL,
  ID_producto INTEGER NOT NULL,
  cantidad INTEGER NOT NULL,
  precio_unidad NUMERIC(15,2) NOT NULL,
  numero_linea SMALLINT NOT NULL,
  PRIMARY KEY (ID_detalle_pedido),
  FOREIGN KEY (ID_pedido) REFERENCES pedido (ID_pedido),
  FOREIGN KEY (ID_producto) REFERENCES producto (ID_producto)
);

CREATE TABLE pago (
  ID_pago INTEGER identity(1,1) NOT NULL,
  ID_cliente INTEGER NOT NULL,
  forma_pago NVARCHAR(40) NOT NULL,
  id_transaccion NVARCHAR(50) NOT NULL,
  fecha_pago date NOT NULL,
  total NUMERIC(15,2) NOT NULL,
  PRIMARY KEY (ID_pago),
  FOREIGN KEY (ID_cliente) REFERENCES cliente (ID_cliente)
);

-- Datos
INSERT INTO oficina VALUES (N''BCN-ES'',N''Barcelona'',N''España'',N''Barcelona'',N''08019'',N''+34 93 3561182'',N''Avenida Diagonal, 38'',N''3A escalera Derecha'');
INSERT INTO oficina VALUES (N''BOS-USA'',N''Boston'',N''EEUU'',N''MA'',N''02108'',N''+1 215 837 0825'',N''1550 Court Place'',N''Suite 102'');
INSERT INTO oficina VALUES (N''LON-UK'',N''Londres'',N''Inglaterra'',N''EMEA'',N''EC2N 1HN'',N''+44 20 78772041'',N''52 Old Broad Street'',N''Ground Floor'');
INSERT INTO oficina VALUES (N''MAD-ES'',N''Madrid'',N''España'',N''Madrid'',N''28032'',N''+34 91 7514487'',N''Bulevar Indalecio Prieto, 32'',N'''');
INSERT INTO oficina VALUES (N''PAR-FR'',N''Paris'',N''Francia'',N''EMEA'',N''75017'',N''+33 14 723 4404'',N''29 Rue Jouffroy d''''abbans'',N'''');
INSERT INTO oficina VALUES (N''SFC-USA'',N''San Francisco'',N''EEUU'',N''CA'',N''94080'',N''+1 650 219 4782'',N''100 Market Street'',N''Suite 300'');
INSERT INTO oficina VALUES (N''SYD-AU'',N''Sydney'',N''Australia'',N''APAC'',N''NSW 2010'',N''+61 2 9264 2451'',N''5-11 Wentworth Avenue'',N''Floor #2'');
INSERT INTO oficina VALUES (N''TAL-ES'',N''Talavera de la Reina'',N''España'',N''Castilla-LaMancha'',N''45632'',N''+34 925 867231'',N''Francisco Aguirre, 32'',N''5º piso (exterior)'');
INSERT INTO oficina VALUES (N''TOK-JP'',N''Tokyo'',N''Japón'',N''Chiyoda-Ku'',N''102-8578'',N''+81 33 224 5000'',N''4-1 Kioicho'',N'''');

INSERT INTO empleado VALUES (N''Marcos'',N''Magaña'',N''Perez'',N''3897'',N''marcos@jardineria.es'',8,NULL,N''Director General'');
INSERT INTO empleado VALUES (N''Ruben'',N''López'',N''Martinez'',N''2899'',N''rlopez@jardineria.es'',8,1,N''Subdirector Marketing'');
INSERT INTO empleado VALUES (N''Alberto'',N''Soria'',N''Carrasco'',N''2837'',N''asoria@jardineria.es'',8,2,N''Subdirector Ventas'');
INSERT INTO empleado VALUES (N''Maria'',N''Solís'',N''Jerez'',N''2847'',N''msolis@jardineria.es'',8,2,N''Secretaria'');
INSERT INTO empleado VALUES (N''Felipe'',N''Rosas'',N''Marquez'',N''2844'',N''frosas@jardineria.es'',8,3,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Juan Carlos'',N''Ortiz'',N''Serrano'',N''2845'',N''cortiz@jardineria.es'',8,3,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Carlos'',N''Soria'',N''Jimenez'',N''2444'',N''csoria@jardineria.es'',4,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''Mariano'',N''López'',N''Murcia'',N''2442'',N''mlopez@jardineria.es'',4,7,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Lucio'',N''Campoamor'',N''Martín'',N''2442'',N''lcampoamor@jardineria.es'',4,7,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Hilario'',N''Rodriguez'',N''Huertas'',N''2444'',N''hrodriguez@jardineria.es'',4,7,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Emmanuel'',N''Magaña'',N''Perez'',N''2518'',N''manu@jardineria.es'',1,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''José Manuel'',N''Martinez'',N''De la Osa'',N''2519'',N''jmmart@hotmail.es'',1,11,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''David'',N''Palma'',N''Aceituno'',N''2519'',N''dpalma@jardineria.es'',1,11,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Oscar'',N''Palma'',N''Aceituno'',N''2519'',N''opalma@jardineria.es'',1,11,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Francois'',N''Fignon'',N'''',N''9981'',N''ffignon@gardening.com'',5,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''Lionel'',N''Narvaez'',N'''',N''9982'',N''lnarvaez@gardening.com'',5,15,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Laurent'',N''Serra'',N'''',N''9982'',N''lserra@gardening.com'',5,15,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Michael'',N''Bolton'',N'''',N''7454'',N''mbolton@gardening.com'',6,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''Walter Santiago'',N''Sanchez'',N''Lopez'',N''7454'',N''wssanchez@gardening.com'',6,18,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Hilary'',N''Washington'',N'''',N''7565'',N''hwashington@gardening.com'',2,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''Marcus'',N''Paxton'',N'''',N''7565'',N''mpaxton@gardening.com'',2,20,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Lorena'',N''Paxton'',N'''',N''7665'',N''lpaxton@gardening.com'',2,20,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Nei'',N''Nishikori'',N'''',N''8734'',N''nnishikori@gardening.com'',9,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''Narumi'',N''Riko'',N'''',N''8734'',N''nriko@gardening.com'',9,23,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Takuma'',N''Nomura'',N'''',N''8735'',N''tnomura@gardening.com'',9,23,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Amy'',N''Johnson'',N'''',N''3321'',N''ajohnson@gardening.com'',3,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''Larry'',N''Westfalls'',N'''',N''3322'',N''lwestfalls@gardening.com'',3,26,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''John'',N''Walton'',N'''',N''3322'',N''jwalton@gardening.com'',3,26,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Kevin'',N''Fallmer'',N'''',N''3210'',N''kfalmer@gardening.com'',7,3,N''Director Oficina'');
INSERT INTO empleado VALUES (N''Julian'',N''Bellinelli'',N'''',N''3211'',N''jbellinelli@gardening.com'',7,29,N''Representante Ventas'');
INSERT INTO empleado VALUES (N''Mariko'',N''Kishi'',N'''',N''3211'',N''mkishi@gardening.com'',7,29,N''Representante Ventas'');

INSERT INTO Categoria_producto VALUES (N''Herbaceas'',N''Plantas para jardin decorativas'',NULL,NULL);
INSERT INTO Categoria_producto VALUES (N''Herramientas'',N''2 para todo tipo de acción'',NULL,NULL);
INSERT INTO Categoria_producto VALUES (N''Aromaticas'',N''Plantas aromáticas'',NULL,NULL);
INSERT INTO Categoria_producto VALUES (N''Frutales'',N''Árboles pequeños de producción frutal'',NULL,NULL);
INSERT INTO Categoria_producto VALUES (N''Ornamentales'',N''Plantas vistosas para la decoración del jardín'',NULL,NULL);

INSERT INTO cliente VALUES (N''GoldFish Garden'',N''Daniel G'',N''GoldFish'',N''5556901745'',N''5556901746'',N''False Street 52 2 A'',NULL,N''San Francisco'',NULL,N''USA'',N''24006'',19,3000);
INSERT INTO cliente VALUES (N''Gardening Associates'',N''Anne'',N''Wright'',N''5557410345'',N''5557410346'',N''Wall-e Avenue'',NULL,N''Miami'',N''Miami'',N''USA'',N''24010'',19,6000);
INSERT INTO cliente VALUES (N''Gerudo Valley'',N''Link'',N''Flaute'',N''5552323129'',N''5552323128'',N''Oaks Avenue nº22'',NULL,N''New York'',NULL,N''USA'',N''85495'',22,12000);
INSERT INTO cliente VALUES (N''Tendo Garden'',N''Akane'',N''Tendo'',N''55591233210'',N''55591233211'',N''Null Street nº69'',NULL,N''Miami'',NULL,N''USA'',N''696969'',22,600000);
INSERT INTO cliente VALUES (N''Lasas S.A.'',N''Antonio'',N''Lasas'',N''34916540145'',N''34914851312'',N''C/Leganes 15'',NULL,N''Fuenlabrada'',N''Madrid'',N''Spain'',N''28945'',8,154310);
INSERT INTO cliente VALUES (N''Beragua'',N''Jose'',N''Bermejo'',N''654987321'',N''916549872'',N''C/pintor segundo'',N''Getafe'',N''Madrid'',N''Madrid'',N''Spain'',N''28942'',11,20000);
INSERT INTO cliente VALUES (N''Club Golf Puerta del hierro'',N''Paco'',N''Lopez'',N''62456810'',N''919535678'',N''C/sinesio delgado'',N''Madrid'',N''Madrid'',N''Madrid'',N''Spain'',N''28930'',11,40000);
INSERT INTO cliente VALUES (N''Naturagua'',N''Guillermo'',N''Rengifo'',N''689234750'',N''916428956'',N''C/majadahonda'',N''Boadilla'',N''Madrid'',N''Madrid'',N''Spain'',N''28947'',11,32000);
INSERT INTO cliente VALUES (N''DaraDistribuciones'',N''David'',N''Serrano'',N''675598001'',N''916421756'',N''C/azores'',N''Fuenlabrada'',N''Madrid'',N''Madrid'',N''Spain'',N''28946'',11,50000);
INSERT INTO cliente VALUES (N''Madrileña de riegos'',N''Jose'',N''Tacaño'',N''655983045'',N''916689215'',N''C/Lagañas'',N''Fuenlabrada'',N''Madrid'',N''Madrid'',N''Spain'',N''28943'',11,20000);
INSERT INTO cliente VALUES (N''Lasas S.A.'',N''Antonio'',N''Lasas'',N''34916540145'',N''34914851312'',N''C/Leganes 15'',NULL,N''Fuenlabrada'',N''Madrid'',N''Spain'',N''28945'',8,154310);
INSERT INTO cliente VALUES (N''Camunas Jardines S.L.'',N''Pedro'',N''Camunas'',N''34914873241'',N''34914871541'',N''C/Virgenes 45'',N''C/Princesas 2 1ºB'',N''San Lorenzo del Escorial'',N''Madrid'',N''Spain'',N''28145'',8,16481);
INSERT INTO cliente VALUES (N''Dardena S.A.'',N''Juan'',N''Rodriguez'',N''34912453217'',N''34912484764'',N''C/Nueva York 74'',NULL,N''Madrid'',N''Madrid'',N''Spain'',N''28003'',8,321000);
INSERT INTO cliente VALUES (N''Jardin de Flores'',N''Javier'',N''Villar'',N''654865643'',N''914538776'',N''C/ Oña 34'',NULL,N''Madrid'',N''Madrid'',N''Spain'',N''28950'',30,40000);
INSERT INTO cliente VALUES (N''Flores Marivi'',N''Maria'',N''Rodriguez'',N''666555444'',N''912458657'',N''C/Leganes24'',NULL,N''Fuenlabrada'',N''Madrid'',N''Spain'',N''28945'',5,1500);
INSERT INTO cliente VALUES (N''Flowers, S.A'',N''Beatriz'',N''Fernandez'',N''698754159'',N''978453216'',N''C/Luis Salquillo4'',NULL,N''Montornes del valles'',N''Barcelona'',N''Spain'',N''24586'',5,3500);
INSERT INTO cliente VALUES (N''Naturajardin'',N''Victoria'',N''Cruz'',N''612343529'',N''916548735'',N''Plaza Magallón 15'',NULL,N''Madrid'',N''Madrid'',N''Spain'',N''28011'',30,5050);
INSERT INTO cliente VALUES (N''Golf S.A.'',N''Luis'',N''Martinez'',N''916458762'',N''912354475'',N''C/Estancado'',NULL,N''Santa cruz de Tenerife'',N''Islas Canarias'',N''Spain'',N''38297'',12,30000);
INSERT INTO cliente VALUES (N''Americh Golf Management SL'',N''Mario'',N''Suarez'',N''964493072'',N''964493063'',N''C/Letardo'',NULL,N''Barcelona'',N''Cataluña'',N''Spain'',N''12320'',12,20000);
INSERT INTO cliente VALUES (N''Aloha'',N''Cristian'',N''Rodrigez'',N''916485852'',N''914489898'',N''C/Roman 3'',NULL,N''Canarias'',N''Canarias'',N''Spain'',N''35488'',12,50000);
INSERT INTO cliente VALUES (N''El Prat'',N''Francisco'',N''Camacho'',N''916882323'',N''916493211'',N''Avenida Tibidabo'',NULL,N''Barcelona'',N''Cataluña'',N''Spain'',N''12320'',12,30000);
INSERT INTO cliente VALUES (N''Sotogrande'',N''Maria'',N''Santillana'',N''915576622'',N''914825645'',N''C/Paseo del Parque'',NULL,N''Sotogrande'',N''Cadiz'',N''Spain'',N''11310'',12,60000);
INSERT INTO cliente VALUES (N''Vivero Humanes'',N''Federico'',N''Gomez'',N''654987690'',N''916040875'',N''C/Miguel Echegaray 54'',NULL,N''Humanes'',N''Madrid'',N''Spain'',N''28970'',30,7430);
INSERT INTO cliente VALUES (N''Fuenla City'',N''Tony'',N''Muñoz Mena'',N''675842139'',N''915483754'',N''C/Callo 52'',NULL,N''Fuenlabrada'',N''Madrid'',N''Spain'',N''28574'',5,4500);
INSERT INTO cliente VALUES (N''Jardines y Mansiones Cactus SL'',N''Eva María'',N''Sánchez'',N''916877445'',N''914477777'',N''Polígono Industrial Maspalomas, Nº52'',N''Móstoles'',N''Madrid'',N''Madrid'',N''Spain'',N''29874'',9,76000);
INSERT INTO cliente VALUES (N''Jardinerías Matías SL'',N''Matías'',N''San Martín'',N''916544147'',N''917897474'',N''C/Francisco Arce, Nº44'',N''Bustarviejo'',N''Madrid'',N''Madrid'',N''Spain'',N''37845'',9,100500);
INSERT INTO cliente VALUES (N''Agrojardin'',N''Benito'',N''Lopez'',N''675432926'',N''916549264'',N''C/Mar Caspio 43'',NULL,N''Getafe'',N''Madrid'',N''Spain'',N''28904'',30,8040);
INSERT INTO cliente VALUES (N''Top Campo'',N''Joseluis'',N''Sanchez'',N''685746512'',N''974315924'',N''C/Ibiza 32'',NULL,N''Humanes'',N''Madrid'',N''Spain'',N''28574'',5,5500);
INSERT INTO cliente VALUES (N''Jardineria Sara'',N''Sara'',N''Marquez'',N''675124537'',N''912475843'',N''C/Lima 1'',NULL,N''Fuenlabrada'',N''Madrid'',N''Spain'',N''27584'',5,7500);
INSERT INTO cliente VALUES (N''Campohermoso'',N''Luis'',N''Jimenez'',N''645925376'',N''916159116'',N''C/Peru 78'',NULL,N''Fuenlabrada'',N''Madrid'',N''Spain'',N''28945'',30,3250);
INSERT INTO cliente VALUES (N''france telecom'',N''FraÃ§ois'',N''Toulou'',N''(33)5120578961'',N''(33)5120578961'',N''6 place d Alleray 15Ã¨me'',NULL,N''Paris'',NULL,N''France'',N''75010'',16,10000);
INSERT INTO cliente VALUES (N''Musée du Louvre'',N''Pierre'',N''Delacroux'',N''(33)0140205050'',N''(33)0140205442'',N''Quai du Louvre'',NULL,N''Paris'',NULL,N''France'',N''75058'',16,30000);
INSERT INTO cliente VALUES (N''Tutifruti S.A'',N''Jacob'',N''Jones'',N''2 9261-2433'',N''2 9283-1695'',N''level 24, St. Martins Tower.-31 Market St.'',NULL,N''Sydney'',N''Nueva Gales del Sur'',N''Australia'',N''2000'',31,10000);
INSERT INTO cliente VALUES (N''Flores S.L.'',N''Antonio'',N''Romero'',N''654352981'',N''685249700'',N''Avenida España'',NULL,N''Madrid'',N''Fuenlabrada'',N''Spain'',N''29643'',18,6000);
INSERT INTO cliente VALUES (N''The Magic Garden'',N''Richard'',N''Mcain'',N''926523468'',N''9364875882'',N''Lihgting Park'',NULL,N''London'',N''London'',N''United Kingdom'',N''65930'',18,10000);
INSERT INTO cliente VALUES (N''El Jardin Viviente S.L'',N''Justin'',N''Smith'',N''2 8005-7161'',N''2 8005-7162'',N''176 Cumberland Street The rocks'',NULL,N''Sydney'',N''Nueva Gales del Sur'',N''Australia'',N''2003'',31,8000);

INSERT INTO pedido VALUES (N''2006-01-17'',N''2006-01-19'',N''2006-01-19'',N''Entregado'',N''Pagado a plazos'',5);
INSERT INTO pedido VALUES (N''2007-10-23'',N''2007-10-28'',N''2007-10-26'',N''Entregado'',N''La entrega llego antes de lo esperado'',5);
INSERT INTO pedido VALUES (N''2008-06-20'',N''2008-06-25'',NULL,N''Rechazado'',N''Limite de credito superado'',5);
INSERT INTO pedido VALUES (N''2009-01-20'',N''2009-01-26'',NULL,N''Pendiente'',NULL,5);
INSERT INTO pedido VALUES (N''2008-11-09'',N''2008-11-14'',N''2008-11-14'',N''Entregado'',N''El cliente paga la mitad con tarjeta y la otra mitad con efectivo, se le realizan dos facturas'',1);
INSERT INTO pedido VALUES (N''2008-12-22'',N''2008-12-27'',N''2008-12-28'',N''Entregado'',N''El cliente comprueba la integridad del paquete, todo correcto'',1);
INSERT INTO pedido VALUES (N''2009-01-15'',N''2009-01-20'',NULL,N''Pendiente'',N''El cliente llama para confirmar la fecha - Esperando al proveedor'',3);
INSERT INTO pedido VALUES (N''2009-01-20'',N''2009-01-27'',NULL,N''Pendiente'',N''El cliente requiere que el pedido se le entregue de 16:00h a 22:00h'',1);
INSERT INTO pedido VALUES (N''2009-01-22'',N''2009-01-27'',NULL,N''Pendiente'',N''El cliente requiere que el pedido se le entregue de 9:00h a 13:00h'',1);
INSERT INTO pedido VALUES (N''2009-01-12'',N''2009-01-14'',N''2009-01-15'',N''Entregado'',NULL,7);
INSERT INTO pedido VALUES (N''2009-01-02'',N''2009-01-02'',null,N''Rechazado'',N''mal pago'',7);
INSERT INTO pedido VALUES (N''2009-01-09'',N''2009-01-12'',N''2009-01-11'',N''Entregado'',NULL,7);
INSERT INTO pedido VALUES (N''2009-01-06'',N''2009-01-07'',N''2009-01-15'',N''Entregado'',NULL,7);
INSERT INTO pedido VALUES (N''2009-01-08'',N''2009-01-09'',N''2009-01-11'',N''Entregado'',N''mal estado'',7);
INSERT INTO pedido VALUES (N''2009-01-05'',N''2009-01-06'',N''2009-01-07'',N''Entregado'',NULL,9);
INSERT INTO pedido VALUES (N''2009-01-18'',N''2009-02-12'',NULL,N''Pendiente'',N''entregar en murcia'',9);
INSERT INTO pedido VALUES (N''2009-01-20'',N''2009-02-15'',NULL,N''Pendiente'',NULL,9);
INSERT INTO pedido VALUES (N''2009-01-09'',N''2009-01-09'',N''2009-01-09'',N''Rechazado'',N''mal pago'',9);
INSERT INTO pedido VALUES (N''2009-01-11'',N''2009-01-11'',N''2009-01-13'',N''Entregado'',NULL,9);
INSERT INTO pedido VALUES (N''2008-12-30'',N''2009-01-10'',NULL,N''Rechazado'',N''El pedido fue anulado por el cliente'',5);
INSERT INTO pedido VALUES (N''2008-07-14'',N''2008-07-31'',N''2008-07-25'',N''Entregado'',NULL,14);
INSERT INTO pedido VALUES (N''2009-02-02'',N''2009-02-08'',NULL,N''Rechazado'',N''El cliente carece de saldo en la cuenta asociada'',1);
INSERT INTO pedido VALUES (N''2009-02-06'',N''2009-02-12'',NULL,N''Rechazado'',N''El cliente anula la operacion para adquirir mas producto'',3);
INSERT INTO pedido VALUES (N''2009-02-07'',N''2009-02-13'',NULL,N''Entregado'',N''El pedido aparece como entregado pero no sabemos en que fecha'',3);
INSERT INTO pedido VALUES (N''2009-02-10'',N''2009-02-17'',N''2009-02-20'',N''Entregado'',N''El cliente se queja bastante de la espera asociada al producto'',3);
INSERT INTO pedido VALUES (N''2008-08-01'',N''2008-09-01'',N''2008-09-01'',N''Rechazado'',N''El cliente no está conforme con el pedido'',14);
INSERT INTO pedido VALUES (N''2008-08-03'',N''2008-09-03'',N''2008-08-31'',N''Entregado'',NULL,13);
INSERT INTO pedido VALUES (N''2008-09-04'',N''2008-09-30'',N''2008-10-04'',N''Rechazado'',N''El cliente ha rechazado por llegar 5 dias tarde'',13);
INSERT INTO pedido VALUES (N''2007-01-07'',N''2007-01-19'',N''2007-01-27'',N''Entregado'',N''Entrega tardia, el cliente puso reclamacion'',4);
INSERT INTO pedido VALUES (N''2007-05-20'',N''2007-05-28'',NULL,N''Rechazado'',N''El pedido fue anulado por el cliente'',4);
INSERT INTO pedido VALUES (N''2007-06-20'',N''2008-06-28'',N''2008-06-28'',N''Entregado'',N''Pagado a plazos'',4);
INSERT INTO pedido VALUES (N''2008-03-10'',N''2009-03-20'',NULL,N''Rechazado'',N''Limite de credito superado'',4);
INSERT INTO pedido VALUES (N''2008-10-15'',N''2008-12-15'',N''2008-12-10'',N''Entregado'',NULL,14);
INSERT INTO pedido VALUES (N''2008-11-03'',N''2009-11-13'',NULL,N''Pendiente'',N''El pedido nunca llego a su destino'',4);
INSERT INTO pedido VALUES (N''2009-03-05'',N''2009-03-06'',N''2009-03-07'',N''Entregado'',NULL,19);
INSERT INTO pedido VALUES (N''2009-03-06'',N''2009-03-07'',N''2009-03-09'',N''Pendiente'',NULL,19);
INSERT INTO pedido VALUES (N''2009-03-09'',N''2009-03-10'',N''2009-03-13'',N''Rechazado'',NULL,19);
INSERT INTO pedido VALUES (N''2009-03-12'',N''2009-03-13'',N''2009-03-13'',N''Entregado'',NULL,19);
INSERT INTO pedido VALUES (N''2009-03-22'',N''2009-03-23'',N''2009-03-27'',N''Entregado'',NULL,19);
INSERT INTO pedido VALUES (N''2009-03-25'',N''2009-03-26'',N''2009-03-28'',N''Pendiente'',NULL,23);
INSERT INTO pedido VALUES (N''2009-03-26'',N''2009-03-27'',N''2009-03-30'',N''Pendiente'',NULL,23);
INSERT INTO pedido VALUES (N''2009-04-01'',N''2009-03-04'',N''2009-03-07'',N''Entregado'',NULL,23);
INSERT INTO pedido VALUES (N''2009-04-03'',N''2009-03-04'',N''2009-03-05'',N''Rechazado'',NULL,23);
INSERT INTO pedido VALUES (N''2009-04-15'',N''2009-03-17'',N''2009-03-17'',N''Entregado'',NULL,23);
INSERT INTO pedido VALUES (N''2008-03-17'',N''2008-03-30'',N''2008-03-29'',N''Entregado'',N''Según el Cliente, el pedido llegó defectuoso'',26);
INSERT INTO pedido VALUES (N''2008-07-12'',N''2008-07-22'',N''2008-07-30'',N''Entregado'',N''El pedido llegó 1 día tarde, pero no hubo queja por parte de la empresa compradora'',26);
INSERT INTO pedido VALUES (N''2008-03-17'',N''2008-08-09'',NULL,N''Pendiente'',N''Al parecer, el pedido se ha extraviado a la altura de Sotalbo (Ávila)'',26);
INSERT INTO pedido VALUES (N''2008-10-01'',N''2008-10-14'',N''2008-10-14'',N''Entregado'',N''Todo se entregó a tiempo y en perfecto estado, a pesar del pésimo estado de las carreteras.'',26);
INSERT INTO pedido VALUES (N''2008-12-07'',N''2008-12-21'',NULL,N''Pendiente'',N''El transportista ha llamado a Eva María para indicarle que el pedido llegará más tarde de lo esperado.'',26);
INSERT INTO pedido VALUES (N''2008-10-15'',N''2008-11-15'',N''2008-11-09'',N''Entregado'',N''El pedido llega 6 dias antes'',13);
INSERT INTO pedido VALUES (N''2009-01-11'',N''2009-02-11'',NULL,N''Pendiente'',NULL,14);
INSERT INTO pedido VALUES (N''2008-12-10'',N''2009-01-10'',N''2009-01-11'',N''Entregado'',N''Retrasado 1 dia por problemas de transporte'',14);
INSERT INTO pedido VALUES (N''2008-12-19'',N''2009-01-20'',NULL,N''Rechazado'',N''El cliente a anulado el pedido el dia 2009-01-10'',13);
INSERT INTO pedido VALUES (N''2009-01-05'',N''2009-02-05'',NULL,N''Pendiente'',NULL,13);
INSERT INTO pedido VALUES (N''2009-01-24'',N''2009-01-31'',N''2009-01-30'',N''Entregado'',N''Todo correcto'',3);
INSERT INTO pedido VALUES (N''2008-11-09'',N''2008-11-14'',N''2008-11-14'',N''Entregado'',N''El cliente paga la mitad con tarjeta y la otra mitad con efectivo, se le realizan dos facturas'',1);
INSERT INTO pedido VALUES (N''2008-12-22'',N''2008-12-27'',N''2008-12-28'',N''Entregado'',N''El cliente comprueba la integridad del paquete, todo correcto'',1);
INSERT INTO pedido VALUES (N''2009-01-15'',N''2009-01-20'',NULL,N''Pendiente'',N''El cliente llama para confirmar la fecha - Esperando al proveedor'',3);
INSERT INTO pedido VALUES (N''2009-01-20'',N''2009-01-27'',NULL,N''Pendiente'',N''El cliente requiere que el pedido se le entregue de 16:00h a 22:00h'',1);
INSERT INTO pedido VALUES (N''2009-01-22'',N''2009-01-27'',NULL,N''Pendiente'',N''El cliente requiere que el pedido se le entregue de 9:00h a 13:00h'',1);
INSERT INTO pedido VALUES (N''2009-01-24'',N''2009-01-31'',N''2009-01-30'',N''Entregado'',N''Todo correcto'',1);
INSERT INTO pedido VALUES (N''2009-02-02'',N''2009-02-08'',NULL,N''Rechazado'',N''El cliente carece de saldo en la cuenta asociada'',1);
INSERT INTO pedido VALUES (N''2009-02-06'',N''2009-02-12'',NULL,N''Rechazado'',N''El cliente anula la operacion para adquirir mas producto'',3);
INSERT INTO pedido VALUES (N''2009-02-07'',N''2009-02-13'',NULL,N''Entregado'',N''El pedido aparece como entregado pero no sabemos en que fecha'',3);
INSERT INTO pedido VALUES (N''2009-02-10'',N''2009-02-17'',N''2009-02-20'',N''Entregado'',N''El cliente se queja bastante de la espera asociada al producto'',3);
INSERT INTO pedido VALUES (N''2009-01-14'',N''2009-01-22'',NULL,N''Rechazado'',N''El pedido no llego el dia que queria el cliente por fallo del transporte'',15);
INSERT INTO pedido VALUES (N''2009-01-11'',N''2009-01-13'',N''2009-01-13'',N''Entregado'',N''El pedido llego perfectamente'',15);
INSERT INTO pedido VALUES (N''2008-11-15'',N''2008-11-23'',N''2008-11-23'',N''Entregado'',NULL,15);
INSERT INTO pedido VALUES (N''2009-01-03'',N''2009-01-08'',NULL,N''Pendiente'',N''El pedido no pudo ser entregado por problemas meteorologicos'',15);
INSERT INTO pedido VALUES (N''2008-12-15'',N''2008-12-17'',N''2008-12-17'',N''Entregado'',N''Fue entregado, pero faltaba mercancia que sera entregada otro dia'',15);
INSERT INTO pedido VALUES (N''2009-01-12'',N''2009-01-13'',N''2009-01-13'',N''Entregado'',NULL,28);
INSERT INTO pedido VALUES (N''2009-01-25'',N''2009-01-26'',NULL,N''Pendiente'',N''No terminó el pago'',28);
INSERT INTO pedido VALUES (N''2009-01-18'',N''2009-01-24'',NULL,N''Rechazado'',N''Los producto estaban en mal estado'',28);
INSERT INTO pedido VALUES (N''2009-01-20'',N''2009-01-29'',N''2009-01-29'',N''Entregado'',N''El pedido llego un poco mas tarde de la hora fijada'',28);
INSERT INTO pedido VALUES (N''2009-01-24'',N''2009-01-28'',NULL,N''Entregado'',NULL,28);
INSERT INTO pedido VALUES (N''2007-10-05'',N''2007-12-13'',N''2007-12-10'',N''Entregado'',N''La entrega se realizo dias antes de la fecha esperada por lo que el cliente quedo satisfecho'',35);
INSERT INTO pedido VALUES (N''2009-02-07'',N''2008-02-17'',NULL,N''Pendiente'',N''Debido a la nevada caída en la sierra, el pedido no podrá llegar hasta el día '',27);
INSERT INTO pedido VALUES (N''2009-03-18'',N''2009-03-29'',N''2009-03-27'',N''Entregado'',N''Todo se entregó a su debido tiempo, incluso con un día de antelación'',27);
INSERT INTO pedido VALUES (N''2009-04-19'',N''2009-04-30'',N''2009-05-03'',N''Entregado'',N''El pedido se entregó tarde debido a la festividad celebrada en España durante esas fechas'',27);
INSERT INTO pedido VALUES (N''2009-05-03'',N''2009-05-30'',N''2009-05-17'',N''Entregado'',N''El pedido se entregó antes de lo esperado.'',27);
INSERT INTO pedido VALUES (N''2009-10-18'',N''2009-11-01'',NULL,N''Pendiente'',N''El pedido está en camino.'',27);
INSERT INTO pedido VALUES (N''2008-01-04'',N''2008-01-19'',N''2008-01-19'',N''Entregado'',NULL,35);
INSERT INTO pedido VALUES (N''2008-03-20'',N''2008-04-12'',N''2008-04-13'',N''Entregado'',N''La entrega se retraso un dia'',35);
INSERT INTO pedido VALUES (N''2008-10-08'',N''2008-11-25'',N''2008-11-25'',N''Entregado'',NULL,35);
INSERT INTO pedido VALUES (N''2009-01-08'',N''2009-02-13'',NULL,N''Pendiente'',NULL,35);
INSERT INTO pedido VALUES (N''2009-02-15'',N''2009-02-27'',NULL,N''Pendiente'',NULL,16);
INSERT INTO pedido VALUES (N''2009-01-10'',N''2009-01-15'',N''2009-01-15'',N''Entregado'',N''El pedido llego perfectamente'',16);
INSERT INTO pedido VALUES (N''2009-03-07'',N''2009-03-27'',NULL,N''Rechazado'',N''El pedido fue rechazado por el cliente'',16);
INSERT INTO pedido VALUES (N''2008-12-28'',N''2009-01-08'',N''2009-01-08'',N''Entregado'',N''Pago pendiente'',16);
INSERT INTO pedido VALUES (N''2009-01-15'',N''2009-01-20'',N''2009-01-24'',N''Pendiente'',NULL,30);
INSERT INTO pedido VALUES (N''2009-03-02'',N''2009-03-06'',N''2009-03-06'',N''Entregado'',NULL,30);
INSERT INTO pedido VALUES (N''2009-02-14'',N''2009-02-20'',NULL,N''Rechazado'',N''el producto ha sido rechazado por la pesima calidad'',30);
INSERT INTO pedido VALUES (N''2009-05-13'',N''2009-05-15'',N''2009-05-20'',N''Pendiente'',NULL,30);
INSERT INTO pedido VALUES (N''2009-04-06'',N''2009-04-10'',N''2009-04-10'',N''Entregado'',NULL,30);
INSERT INTO pedido VALUES (N''2009-04-09'',N''2009-04-15'',N''2009-04-15'',N''Entregado'',NULL,16);
INSERT INTO pedido VALUES (N''2006-05-25'',N''2006-07-28'',N''2006-07-28'',N''Entregado'',NULL,36);
INSERT INTO pedido VALUES (N''2007-03-19'',N''2007-04-24'',N''2007-04-24'',N''Entregado'',NULL,36);
INSERT INTO pedido VALUES (N''2008-03-05'',N''2008-03-30'',N''2008-03-30'',N''Entregado'',NULL,36);
INSERT INTO pedido VALUES (N''2009-03-05'',N''2009-04-06'',N''2009-05-07'',N''Pendiente'',NULL,36);
INSERT INTO pedido VALUES (N''2008-10-28'',N''2008-11-09'',N''2009-01-09'',N''Rechazado'',N''El producto ha sido rechazado por la tardanza de el envio'',36);
INSERT INTO pedido VALUES (N''2009-01-15'',N''2009-01-29'',N''2009-01-31'',N''Entregado'',N''El envio llego dos dias más tarde debido al mal tiempo'',36);
INSERT INTO pedido VALUES (N''2008-11-29'',N''2009-01-26'',N''2009-02-27'',N''Pendiente'',NULL,36);
INSERT INTO pedido VALUES (N''2008-06-28'',N''2008-08-01'',N''2008-08-01'',N''Entregado'',NULL,35);
INSERT INTO pedido VALUES (N''2008-08-25'',N''2008-10-01'',NULL,N''Rechazado'',N''El pedido ha sido rechazado por la acumulacion de pago pendientes del cliente'',32);
INSERT INTO pedido VALUES (N''2009-02-15'',N''2009-02-27'',NULL,N''Pendiente'',NULL,16);
INSERT INTO pedido VALUES (N''2009-01-10'',N''2009-01-15'',N''2009-01-15'',N''Entregado'',N''El pedido llego perfectamente'',16);
INSERT INTO pedido VALUES (N''2009-03-07'',N''2009-03-27'',NULL,N''Rechazado'',N''El pedido fue rechazado por el cliente'',16);
INSERT INTO pedido VALUES (N''2008-12-28'',N''2009-01-08'',N''2009-01-08'',N''Entregado'',N''Pago pendiente'',16);
INSERT INTO pedido VALUES (N''2009-04-09'',N''2009-04-15'',N''2009-04-15'',N''Entregado'',NULL,16);
INSERT INTO pedido VALUES (N''2009-01-15'',N''2009-01-20'',N''2009-01-24'',N''Pendiente'',NULL,30);
INSERT INTO pedido VALUES (N''2009-03-02'',N''2009-03-06'',N''2009-03-06'',N''Entregado'',NULL,30);
INSERT INTO pedido VALUES (N''2009-02-14'',N''2009-02-20'',NULL,N''Rechazado'',N''el producto ha sido rechazado por la pesima calidad'',30);
INSERT INTO pedido VALUES (N''2009-05-13'',N''2009-05-15'',N''2009-05-20'',N''Pendiente'',NULL,30);
INSERT INTO pedido VALUES (N''2009-04-06'',N''2009-04-10'',N''2009-04-10'',N''Entregado'',NULL,30);
INSERT INTO pedido VALUES (N''2008-11-10'',N''2008-12-10'',N''2008-12-29'',N''Rechazado'',N''El pedido ha sido rechazado por el cliente por el retraso en la entrega'',36);

INSERT INTO producto VALUES (N''11679'',N''Sierra de Poda 400MM'',2,N''0,258'',N''HiperGarden Tools'',N''Gracias a la poda se consigue manipular un poco la naturaleza, dándole la forma que más nos guste. Este trabajo básico de jardinería también facilita que las plantas crezcan de un modo más equilibrado, y que las flores y los frutos vuelvan cada año con regularidad. Lo mejor es dar forma cuando los ejemplares son jóvenes, de modo que exijan pocos cuidados cuando sean adultos. Además de saber cuándo y cómo hay que podar, tener unas 2 adecuadas para esta labor es también de vital importancia.'',15,14,11);
INSERT INTO producto VALUES (N''21636'',N''Pala'',2,N''0,156'',N''HiperGarden Tools'',N''Palas de acero con cresta de corte en la punta para cortar bien el terreno. Buena penetración en tierras muy compactas.'',15,14,13);
INSERT INTO producto VALUES (N''22225'',N''Rastrillo de Jardín'',2,N''1,064'',N''HiperGarden Tools'',N''Fabuloso rastillo que le ayudará a eliminar piedras, hojas, ramas y otros elementos incómodos en su jardín.'',15,12,11);
INSERT INTO producto VALUES (N''30310'',N''Azadón'',2,N''0,168'',N''HiperGarden Tools'',N''Longitud:24cm. Herramienta fabricada en acero y pintura epoxi,alargando su durabilidad y preveniendo la corrosión.Diseño pensado para el ahorro de trabajo.'',15,12,11);
INSERT INTO producto VALUES (N''AR-001'',N''Ajedrea'',3,N''15-20'',N''Murcia Seasons'',N''Planta aromática que fresca se utiliza para condimentar carnes y ensaladas, y seca, para pastas, sopas y guisantes'',140,1,0);
INSERT INTO producto VALUES (N''AR-002'',N''Lavándula Dentata'',3,N''15-20'',N''Murcia Seasons'',N''Espliego de jardín, Alhucema rizada, Alhucema dentada, Cantueso rizado. Familia: Lamiaceae.Origen: España y Portugal. Mata de unos 60 cm de alto. Las hojas son aromáticas, dentadas y de color verde grisáceas.  Produce compactas espigas de flores pequeñas, ligeramente aromáticas, tubulares,de color azulado y con brácteas púrpuras.  Frutos: nuececillas alargadas encerradas en el tubo del cáliz.  Se utiliza en jardineria y no en perfumeria como otros cantuesos, espliegos y lavandas.  Tiene propiedades aromatizantes y calmantes. Adecuadas para la formación de setos bajos. Se dice que su aroma ahuyenta pulgones y otros insectos perjudiciales para las plantas vecinas.'',140,1,0);
INSERT INTO producto VALUES (N''AR-003'',N''Mejorana'',3,N''15-20'',N''Murcia Seasons'',N''Origanum majorana. No hay que confundirlo con el orégano. Su sabor se parece más al tomillo, pero es más dulce y aromático.Se usan las hojas frescas o secas, picadas, machacadas o en polvo, en sopas, rellenos, quiches y tartas, tortillas, platos con papas y, como aderezo, en ramilletes de hierbas.El sabor delicado de la mejorana se elimina durante la cocción, de manera que es mejor agregarla cuando el plato esté en su punto o en aquéllos que apenas necesitan cocción.'',140,1,0);
INSERT INTO producto VALUES (N''AR-004'',N''Melissa '',3,N''15-20'',N''Murcia Seasons'',N''Es una planta perenne (dura varios años) conocida por el agradable y característico olor a limón que desprenden en verano. Nunca debe faltar en la huerta o jardín por su agradable aroma y por los variados usos que tiene: planta olorosa, condimentaria y medicinal. Su cultivo es muy fácil. Le va bien un suelo ligero, con buen drenaje y riego sin exceso. A pleno sol o por lo menos 5 horas de sol por día. Cada año, su abonado mineral correspondiente.En otoño, la melisa pierde el agradable olor a limón que desprende en verano sus flores azules y blancas. En este momento se debe cortar a unos 20 cm. del suelo. Brotará de forma densa en primavera.'',140,1,0);
INSERT INTO producto VALUES (N''AR-005'',N''Mentha Sativa'',3,N''15-20'',N''Murcia Seasons'',N''¿Quién no conoce la Hierbabuena? Se trata de una plantita muy aromática, agradable y cultivada extensamente por toda España. Es hierba perenne (por tanto vive varios años, no es anual). Puedes cultivarla en maceta o plantarla en la tierra del jardín o en un rincón del huerto. Lo más importante es que cuente con bastante agua. En primavera debes aportar fertilizantes minerales. Vive mejor en semisombra que a pleno sol.Si ves orugas o los agujeros en hojas consecuencia de su ataque, retíralas una a una a mano; no uses insecticidas químicos.'',140,1,0);
INSERT INTO producto VALUES (N''AR-006'',N''Petrosilium Hortense (Peregil)'',3,N''15-20'',N''Murcia Seasons'',N''Nombre científico o latino: Petroselinum hortense, Petroselinum crispum. Nombre común o vulgar: Perejil, Perejil rizado Familia: Umbelliferae (Umbelíferas). Origen: el origen del perejil se encuentra en el Mediterraneo. Esta naturalizada en casi toda Europa. Se utiliza como condimento y para adorno, pero también en ensaladas. Se suele regalar en las fruterías y verdulerías.El perejil lo hay de 2 tipos: de hojas planas y de hojas rizadas.'',140,1,0);
INSERT INTO producto VALUES (N''AR-007'',N''Salvia Mix'',3,N''15-20'',N''Murcia Seasons'',N''La Salvia es un pequeño arbusto que llega hasta el metro de alto.Tiene una vida breve, de unos pocos años.En el jardín, como otras aromáticas, queda muy bien en una rocalla o para hacer una bordura perfumada a cada lado de un camino de Salvia. Abona después de cada corte y recorta el arbusto una vez pase la floración.'',140,1,0);
INSERT INTO producto VALUES (N''AR-008'',N''Thymus Citriodra (Tomillo limón)'',3,N''15-20'',N''Murcia Seasons'',N''Nombre común o vulgar: Tomillo, Tremoncillo Familia: Labiatae (Labiadas).Origen: Región mediterránea.Arbustillo bajo, de 15 a 40 cm de altura. Las hojas son muy pequeñas, de unos 6 mm de longitud; según la variedad pueden ser verdes, verdes grisáceas, amarillas, o jaspeadas. Las flores aparecen de mediados de primavera hasta bien entrada la época estival y se presentan en racimos terminales que habitualmente son de color violeta o púrpura aunque también pueden ser blancas. Esta planta despide un intenso y típico aroma, que se incrementa con el roce. El tomillo resulta de gran belleza cuando está en flor. El tomillo atrae a avispas y abejas. En jardinería se usa como manchas, para hacer borduras, para aromatizar el ambiente, llenar huecos, cubrir rocas, para jardines en miniatura, etc. Arranque las flores y hojas secas del tallo y añadálos a un popurri, introdúzcalos en saquitos de hierbas o en la almohada.También puede usar las ramas secas con flores para añadir aroma y textura a cestos abiertos.'',140,1,0);
INSERT INTO producto VALUES (N''AR-009'',N''Thymus Vulgaris'',3,N''15-20'',N''Murcia Seasons'',N''Nombre común o vulgar: Tomillo, Tremoncillo Familia: Labiatae (Labiadas). Origen: Región mediterránea. Arbustillo bajo, de 15 a 40 cm de altura. Las hojas son muy pequeñas, de unos 6 mm de longitud; según la variedad pueden ser verdes, verdes grisáceas, amarillas, o jaspeadas. Las flores aparecen de mediados de primavera hasta bien entrada la época estival y se presentan en racimos terminales que habitualmente son de color violeta o púrpura aunque también pueden ser blancas. Esta planta despide un intenso y típico aroma, que se incrementa con el roce. El tomillo resulta de gran belleza cuando está en flor. El tomillo atrae a avispas y abejas.\r\n En jardinería se usa como manchas, para hacer borduras, para aromatizar el ambiente, llenar huecos, cubrir rocas, para jardines en miniatura, etc. Arranque las flores y hojas secas del tallo y añadálos a un popurri, introdúzcalos en saquitos de hierbas o en la almohada. También puede usar las ramas secas con flores para añadir aroma y textura a cestos abiertos.'',140,1,0);
INSERT INTO producto VALUES (N''AR-010'',N''Santolina Chamaecyparys'',3,N''15-20'',N''Murcia Seasons'',N'''',140,1,0);
INSERT INTO producto VALUES (N''FR-1'',N''Expositor Cítricos Mix'',4,N''100-120'',N''Frutales Talavera S.A'',N'''',15,7,5);
INSERT INTO producto VALUES (N''FR-10'',N''Limonero 2 años injerto'',4,N'''',N''NaranjasValencianas.com'',N''El limonero, pertenece al grupo de los cítricos, teniendo su origen hace unos 20 millones de años en el sudeste asiático. Fue introducido por los árabes en el área mediterránea entre los años 1.000 a 1.200, habiendo experimentando numerosas modificaciones debidas tanto a la selección natural mediante hibridaciones espontáneas como a las producidas por el hombre, en este caso buscando las necesidades del mercado.'',15,7,5);
INSERT INTO producto VALUES (N''FR-100'',N''Nectarina'',4,N''8/10'',N''Frutales Talavera S.A'',N''Se trata de un árbol derivado por mutación de los melocotoneros comunes, y los únicos caracteres diferenciales son la ausencia de tomentosidad en la piel del fruto. La planta, si se deja crecer libremente, adopta un porte globoso con unas dimensiones medias de 4-6 metros'',50,11,8);
INSERT INTO producto VALUES (N''FR-101'',N''Nogal'',4,N''8/10'',N''Frutales Talavera S.A'',N'''',50,13,10);
INSERT INTO producto VALUES (N''FR-102'',N''Olea-Olivos'',4,N''8/10'',N''Frutales Talavera S.A'',N''Existen dos hipótesis sobre el origen del olivo, una que postula que proviene de las costas de Siria, Líbano e Israel y otra que considera que lo considera originario de Asia menor. La llegada a Europa probablemente tuvo lugar de mano de los Fenicios, en transito por Chipre, Creta, e Islas del Mar Egeo, pasando a Grecia y más tarde a Italia. Los primeros indicios de la presencia del olivo en las costas mediterráneas españolas coinciden con el dominio romano, aunque fueron posteriormente los árabes los que impulsaron su cultivo en Andalucía, convirtiendo a España en el primer país productor de aceite de oliva a nivel mundial.'',50,18,14);
INSERT INTO producto VALUES (N''FR-103'',N''Olea-Olivos'',4,N''10/12'',N''Frutales Talavera S.A'',N''Existen dos hipótesis sobre el origen del olivo, una que postula que proviene de las costas de Siria, Líbano e Israel y otra que considera que lo considera originario de Asia menor. La llegada a Europa probablemente tuvo lugar de mano de los Fenicios, en transito por Chipre, Creta, e Islas del Mar Egeo, pasando a Grecia y más tarde a Italia. Los primeros indicios de la presencia del olivo en las costas mediterráneas españolas coinciden con el dominio romano, aunque fueron posteriormente los árabes los que impulsaron su cultivo en Andalucía, convirtiendo a España en el primer país productor de aceite de oliva a nivel mundial.'',50,25,20);
INSERT INTO producto VALUES (N''FR-104'',N''Olea-Olivos'',4,N''12/4'',N''Frutales Talavera S.A'',N''Existen dos hipótesis sobre el origen del olivo, una que postula que proviene de las costas de Siria, Líbano e Israel y otra que considera que lo considera originario de Asia menor. La llegada a Europa probablemente tuvo lugar de mano de los Fenicios, en transito por Chipre, Creta, e Islas del Mar Egeo, pasando a Grecia y más tarde a Italia. Los primeros indicios de la presencia del olivo en las costas mediterráneas españolas coinciden con el dominio romano, aunque fueron posteriormente los árabes los que impulsaron su cultivo en Andalucía, convirtiendo a España en el primer país productor de aceite de oliva a nivel mundial.'',50,49,39);
INSERT INTO producto VALUES (N''FR-105'',N''Olea-Olivos'',4,N''14/16'',N''Frutales Talavera S.A'',N''Existen dos hipótesis sobre el origen del olivo, una que postula que proviene de las costas de Siria, Líbano e Israel y otra que considera que lo considera originario de Asia menor. La llegada a Europa probablemente tuvo lugar de mano de los Fenicios, en transito por Chipre, Creta, e Islas del Mar Egeo, pasando a Grecia y más tarde a Italia. Los primeros indicios de la presencia del olivo en las costas mediterráneas españolas coinciden con el dominio romano, aunque fueron posteriormente los árabes los que impulsaron su cultivo en Andalucía, convirtiendo a España en el primer país productor de aceite de oliva a nivel mundial.'',50,70,56);
INSERT INTO producto VALUES (N''FR-106'',N''Peral'',4,N''8/10'',N''Frutales Talavera S.A'',N''Árbol piramidal, redondeado en su juventud, luego oval, que llega hasta 20 metros de altura y por término medio vive 65 años.Tronco alto, grueso, de corteza agrietada, gris, de la cual se destacan con frecuencia placas lenticulares.Las ramas se insertan formando ángulo agudo con el tronco (45º), de corteza lisa, primero verde y luego gris-violácea, con numerosas lenticelas.'',50,11,8);
INSERT INTO producto VALUES (N''FR-107'',N''Peral'',4,N''10/12'',N''Frutales Talavera S.A'',N''Árbol piramidal, redondeado en su juventud, luego oval, que llega hasta 20 metros de altura y por término medio vive 65 años.Tronco alto, grueso, de corteza agrietada, gris, de la cual se destacan con frecuencia placas lenticulares.Las ramas se insertan formando ángulo agudo con el tronco (45º), de corteza lisa, primero verde y luego gris-violácea, con numerosas lenticelas.'',50,22,17);
INSERT INTO producto VALUES (N''FR-108'',N''Peral'',4,N''12/14'',N''Frutales Talavera S.A'',N''Árbol piramidal, redondeado en su juventud, luego oval, que llega hasta 20 metros de altura y por término medio vive 65 años.Tronco alto, grueso, de corteza agrietada, gris, de la cual se destacan con frecuencia placas lenticulares.Las ramas se insertan formando ángulo agudo con el tronco (45º), de corteza lisa, primero verde y luego gris-violácea, con numerosas lenticelas.'',50,32,25);
INSERT INTO producto VALUES (N''FR-11'',N''Limonero 30/40'',4,N'''',N''NaranjasValencianas.com'',N''El limonero, pertenece al grupo de los cítricos, teniendo su origen hace unos 20 millones de años en el sudeste asiático. Fue introducido por los árabes en el área mediterránea entre los años 1.000 a 1.200, habiendo experimentando numerosas modificaciones debidas tanto a la selección natural mediante hibridaciones espontáneas como a las producidas por el'',15,100,80);
INSERT INTO producto VALUES (N''FR-12'',N''Kunquat '',4,N'''',N''NaranjasValencianas.com'',N''su nombre científico se origina en honor a un hoticultor escocés que recolectó especímenes en China, (\"Fortunella\"), Robert Fortune (1812-1880), y \"margarita\", del latín margaritus-a-um = perla, en alusión a sus pequeños y brillantes frutos. Se trata de un arbusto o árbol pequeño de 2-3 m de altura, inerme o con escasas espinas.Hojas lanceoladas de 4-8 (-15) cm de longitud, con el ápice redondeado y la base cuneada.Tienen el margen crenulado en su mitad superior, el haz verde brillante y el envés más pálido.Pecíolo ligeramente marginado.Flores perfumadas solitarias o agrupadas en inflorescencias axilares, blancas.El fruto es lo más característico, es el más pequeño de todos los cítricos y el único cuya cáscara se puede comer.Frutos pequeños, con semillas, de corteza fina, dulce, aromática y comestible, y de pulpa naranja amarillenta y ligeramente ácida.Sus frutos son muy pequeños y tienen un carácter principalmente ornamental.'',15,21,16);
INSERT INTO producto VALUES (N''FR-13'',N''Kunquat  EXTRA con FRUTA'',4,N''150-170'',N''NaranjasValencianas.com'',N''su nombre científico se origina en honor a un hoticultor escocés que recolectó especímenes en China, (\"Fortunella\"), Robert Fortune (1812-1880), y \"margarita\", del latín margaritus-a-um = perla, en alusión a sus pequeños y brillantes frutos. Se trata de un arbusto o árbol pequeño de 2-3 m de altura, inerme o con escasas espinas.Hojas lanceoladas de 4-8 (-15) cm de longitud, con el ápice redondeado y la base cuneada.Tienen el margen crenulado en su mitad superior, el haz verde brillante y el envés más pálido.Pecíolo ligeramente marginado.Flores perfumadas solitarias o agrupadas en inflorescencias axilares, blancas.El fruto es lo más característico, es el más pequeño de todos los cítricos y el único cuya cáscara se puede comer.Frutos pequeños, con semillas, de corteza fina, dulce, aromática y comestible, y de pulpa naranja amarillenta y ligeramente ácida.Sus frutos son muy pequeños y tienen un carácter principalmente ornamental.'',15,57,45);
INSERT INTO producto VALUES (N''FR-14'',N''Calamondin Mini'',4,N'''',N''Frutales Talavera S.A'',N''Se trata de un pequeño arbolito de copa densa, con tendencia a la verticalidad, inerme o con cortas espinas. Sus hojas son pequeñas, elípticas de 5-10 cm de longitud, con los pecíolos estrechamente alados.Posee 1 o 2 flores en situación axilar, al final de las ramillas.Sus frutos son muy pequeños (3-3,5 cm de diámetro), con pocas semillas, esféricos u ovales, con la zona apical aplanada; corteza de color naranja-rojizo, muy fina y fácilmente separable de la pulpa, que es dulce, ácida y comestible..'',15,10,8);
INSERT INTO producto VALUES (N''FR-15'',N''Calamondin Copa '',4,N'''',N''Frutales Talavera S.A'',N''Se trata de un pequeño arbolito de copa densa, con tendencia a la verticalidad, inerme o con cortas espinas. Sus hojas son pequeñas, elípticas de 5-10 cm de longitud, con los pecíolos estrechamente alados.Posee 1 o 2 flores en situación axilar, al final de las ramillas.Sus frutos son muy pequeños (3-3,5 cm de diámetro), con pocas semillas, esféricos u ovales, con la zona apical aplanada; corteza de color naranja-rojizo, muy fina y fácilmente separable de la pulpa, que es dulce, ácida y comestible..'',15,25,20);
INSERT INTO producto VALUES (N''FR-16'',N''Calamondin Copa EXTRA Con FRUTA'',4,N''100-120'',N''Frutales Talavera S.A'',N''Se trata de un pequeño arbolito de copa densa, con tendencia a la verticalidad, inerme o con cortas espinas. Sus hojas son pequeñas, elípticas de 5-10 cm de longitud, con los pecíolos estrechamente alados.Posee 1 o 2 flores en situación axilar, al final de las ramillas.Sus frutos son muy pequeños (3-3,5 cm de diámetro), con pocas semillas, esféricos u ovales, con la zona apical aplanada; corteza de color naranja-rojizo, muy fina y fácilmente separable de la pulpa, que es dulce, ácida y comestible..'',15,45,36);
INSERT INTO producto VALUES (N''FR-17'',N''Rosal bajo 1Âª -En maceta-inicio brotación'',4,N'''',N''Frutales Talavera S.A'',N'''',15,2,1);
INSERT INTO producto VALUES (N''FR-18'',N''ROSAL TREPADOR'',4,N'''',N''Frutales Talavera S.A'',N'''',350,4,3);
INSERT INTO producto VALUES (N''FR-19'',N''Camelia Blanco, Chrysler Rojo, Soraya Naranja, '',4,N'''',N''NaranjasValencianas.com'',N'''',350,4,3);
INSERT INTO producto VALUES (N''FR-2'',N''Naranjo -Plantón joven 1 año injerto'',4,N'''',N''NaranjasValencianas.com'',N''El naranjo es un árbol pequeño, que no supera los 3-5 metros de altura, con una copa compacta, cónica, transformada en esérica gracias a la poda. Su tronco es de color gris y liso, y las hojas son perennes, coriáceas, de un verde intenso y brillante, con forma oval o elíptico-lanceolada. Poseen, en el caso del naranjo amargo, un típico peciolo alado en forma de Â‘corazónÂ’, que en el naranjo dulce es más estrecho y menos patente.'',15,6,4);
INSERT INTO producto VALUES (N''FR-20'',N''Landora Amarillo, Rose Gaujard bicolor blanco-rojo'',4,N'''',N''Frutales Talavera S.A'',N'''',350,4,3);
INSERT INTO producto VALUES (N''FR-21'',N''Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte'',4,N'''',N''Frutales Talavera S.A'',N'''',350,4,3);
INSERT INTO producto VALUES (N''FR-22'',N''Pitimini rojo'',4,N'''',N''Frutales Talavera S.A'',N'''',350,4,3);
INSERT INTO producto VALUES (N''FR-23'',N''Rosal copa '',4,N'''',N''Frutales Talavera S.A'',N'''',400,8,6);
INSERT INTO producto VALUES (N''FR-24'',N''Albaricoquero Corbato'',4,N'''',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',400,8,6);
INSERT INTO producto VALUES (N''FR-25'',N''Albaricoquero Moniqui'',4,N'''',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',400,8,6);
INSERT INTO producto VALUES (N''FR-26'',N''Albaricoquero Kurrot'',4,N'''',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',400,8,6);
INSERT INTO producto VALUES (N''FR-27'',N''Cerezo Burlat'',4,N'''',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',400,8,6);
INSERT INTO producto VALUES (N''FR-28'',N''Cerezo Picota'',4,N'''',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',400,8,6);
INSERT INTO producto VALUES (N''FR-29'',N''Cerezo Napoleón'',4,N'''',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',400,8,6);
INSERT INTO producto VALUES (N''FR-3'',N''Naranjo 2 años injerto'',4,N'''',N''NaranjasValencianas.com'',N''El naranjo es un árbol pequeño, que no supera los 3-5 metros de altura, con una copa compacta, cónica, transformada en esérica gracias a la poda. Su tronco es de color gris y liso, y las hojas son perennes, coriáceas, de un verde intenso y brillante, con forma oval o elíptico-lanceolada. Poseen, en el caso del naranjo amargo, un típico peciolo alado en forma de Â‘corazónÂ’, que en el naranjo dulce es más estrecho y menos patente.'',15,7,5);
INSERT INTO producto VALUES (N''FR-30'',N''Ciruelo R. Claudia Verde   '',4,N'''',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',400,8,6);
INSERT INTO producto VALUES (N''FR-31'',N''Ciruelo Santa Rosa'',4,N'''',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',400,8,6);
INSERT INTO producto VALUES (N''FR-32'',N''Ciruelo Golden Japan'',4,N'''',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',400,8,6);
INSERT INTO producto VALUES (N''FR-33'',N''Ciruelo Friar'',4,N'''',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',400,8,6);
INSERT INTO producto VALUES (N''FR-34'',N''Ciruelo Reina C. De Ollins'',4,N'''',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',400,8,6);
INSERT INTO producto VALUES (N''FR-35'',N''Ciruelo Claudia Negra'',4,N'''',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',400,8,6);
INSERT INTO producto VALUES (N''FR-36'',N''Granado Mollar de Elche'',4,N'''',N''Frutales Talavera S.A'',N''pequeño árbol caducifolio, a veces con porte arbustivo, de 3 a 6 m de altura, con el tronco retorcido. Madera dura y corteza escamosa de color grisáceo. Las ramitas jóvenes son más o menos cuadrangulares o angostas y de cuatro alas, posteriormente se vuelven redondas con corteza de color café grisáceo, la mayoría de las ramas, pero especialmente las pequeñas ramitas axilares, son en forma de espina o terminan en una espina aguda; la copa es extendida.'',400,9,7);
INSERT INTO producto VALUES (N''FR-37'',N''Higuera Napolitana'',4,N'''',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',400,9,7);
INSERT INTO producto VALUES (N''FR-38'',N''Higuera Verdal'',4,N'''',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',400,9,7);
INSERT INTO producto VALUES (N''FR-39'',N''Higuera Breva'',4,N'''',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',400,9,7);
INSERT INTO producto VALUES (N''FR-4'',N''Naranjo calibre 8/10'',4,N'''',N''NaranjasValencianas.com'',N''El naranjo es un árbol pequeño, que no supera los 3-5 metros de altura, con una copa compacta, cónica, transformada en esérica gracias a la poda. Su tronco es de color gris y liso, y las hojas son perennes, coriáceas, de un verde intenso y brillante, con forma oval o elíptico-lanceolada. Poseen, en el caso del naranjo amargo, un típico peciolo alado en forma de Â‘corazónÂ’, que en el naranjo dulce es más estrecho y menos patente.'',15,29,23);
INSERT INTO producto VALUES (N''FR-40'',N''Manzano Starking Delicious'',4,N'''',N''Frutales Talavera S.A'',N''alcanza como máximo 10 m. de altura y tiene una copa globosa. Tronco derecho que normalmente alcanza de 2 a 2,5 m. de altura, con corteza cubierta de lenticelas, lisa, adherida, de color ceniciento verdoso sobre los ramos y escamosa y gris parda sobre las partes viejas del árbol. Tiene una vida de unos 60-80 años. Las ramas se insertan en ángulo abierto sobre el tallo, de color verde oscuro, a veces tendiendo a negruzco o violáceo. Los brotes jóvenes terminan con frecuencia en una espina'',400,8,6);
INSERT INTO producto VALUES (N''FR-41'',N''Manzano Reineta'',4,N'''',N''Frutales Talavera S.A'',N''alcanza como máximo 10 m. de altura y tiene una copa globosa. Tronco derecho que normalmente alcanza de 2 a 2,5 m. de altura, con corteza cubierta de lenticelas, lisa, adherida, de color ceniciento verdoso sobre los ramos y escamosa y gris parda sobre las partes viejas del árbol. Tiene una vida de unos 60-80 años. Las ramas se insertan en ángulo abierto sobre el tallo, de color verde oscuro, a veces tendiendo a negruzco o violáceo. Los brotes jóvenes terminan con frecuencia en una espina'',400,8,6);
INSERT INTO producto VALUES (N''FR-42'',N''Manzano Golden Delicious'',4,N'''',N''Frutales Talavera S.A'',N''alcanza como máximo 10 m. de altura y tiene una copa globosa. Tronco derecho que normalmente alcanza de 2 a 2,5 m. de altura, con corteza cubierta de lenticelas, lisa, adherida, de color ceniciento verdoso sobre los ramos y escamosa y gris parda sobre las partes viejas del árbol. Tiene una vida de unos 60-80 años. Las ramas se insertan en ángulo abierto sobre el tallo, de color verde oscuro, a veces tendiendo a negruzco o violáceo. Los brotes jóvenes terminan con frecuencia en una espina'',400,8,6);
INSERT INTO producto VALUES (N''FR-43'',N''Membrillero Gigante de Wranja'',4,N'''',N''Frutales Talavera S.A'',N'''',400,8,6);
INSERT INTO producto VALUES (N''FR-44'',N''Melocotonero Spring Crest'',4,N'''',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',400,8,6);
INSERT INTO producto VALUES (N''FR-45'',N''Melocotonero Amarillo de Agosto'',4,N'''',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',400,8,6);
INSERT INTO producto VALUES (N''FR-46'',N''Melocotonero Federica'',4,N'''',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',400,8,6);
INSERT INTO producto VALUES (N''FR-47'',N''Melocotonero Paraguayo'',4,N'''',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',400,8,6);
INSERT INTO producto VALUES (N''FR-48'',N''Nogal Común'',4,N'''',N''Frutales Talavera S.A'',N'''',400,9,7);
INSERT INTO producto VALUES (N''FR-49'',N''Parra Uva de Mesa'',4,N'''',N''Frutales Talavera S.A'',N'''',400,8,6);
INSERT INTO producto VALUES (N''FR-5'',N''Mandarino -Plantón joven'',4,N'''',N''Frutales Talavera S.A'',N'''',15,6,4);
INSERT INTO producto VALUES (N''FR-50'',N''Peral Castell'',4,N'''',N''Frutales Talavera S.A'',N''Árbol piramidal, redondeado en su juventud, luego oval, que llega hasta 20 metros de altura y por término medio vive 65 años.Tronco alto, grueso, de corteza agrietada, gris, de la cual se destacan con frecuencia placas lenticulares.Las ramas se insertan formando ángulo agudo con el tronco (45º), de corteza lisa, primero verde y luego gris-violácea, con numerosas lenticelas.'',400,8,6);
INSERT INTO producto VALUES (N''FR-51'',N''Peral Williams'',4,N'''',N''Frutales Talavera S.A'',N''Árbol piramidal, redondeado en su juventud, luego oval, que llega hasta 20 metros de altura y por término medio vive 65 años.Tronco alto, grueso, de corteza agrietada, gris, de la cual se destacan con frecuencia placas lenticulares.Las ramas se insertan formando ángulo agudo con el tronco (45º), de corteza lisa, primero verde y luego gris-violácea, con numerosas lenticelas.'',400,8,6);
INSERT INTO producto VALUES (N''FR-52'',N''Peral Conference'',4,N'''',N''Frutales Talavera S.A'',N''Árbol piramidal, redondeado en su juventud, luego oval, que llega hasta 20 metros de altura y por término medio vive 65 años.Tronco alto, grueso, de corteza agrietada, gris, de la cual se destacan con frecuencia placas lenticulares.Las ramas se insertan formando ángulo agudo con el tronco (45º), de corteza lisa, primero verde y luego gris-violácea, con numerosas lenticelas.'',400,8,6);
INSERT INTO producto VALUES (N''FR-53'',N''Peral Blanq. de Aranjuez'',4,N'''',N''Frutales Talavera S.A'',N''Árbol piramidal, redondeado en su juventud, luego oval, que llega hasta 20 metros de altura y por término medio vive 65 años.Tronco alto, grueso, de corteza agrietada, gris, de la cual se destacan con frecuencia placas lenticulares.Las ramas se insertan formando ángulo agudo con el tronco (45º), de corteza lisa, primero verde y luego gris-violácea, con numerosas lenticelas.'',400,8,6);
INSERT INTO producto VALUES (N''FR-54'',N''Níspero Tanaca'',4,N'''',N''Frutales Talavera S.A'',N''Aunque originario del Sudeste de China, el níspero llegó a Europa procedente de Japón en el siglo XVIII como árbol ornamental. En el siglo XIX se inició el consumo de los frutos en toda el área mediterránea, donde se adaptó muy bien a las zonas de cultivo de los cítricos.El cultivo intensivo comenzó a desarrollarse a finales de los años 60 y principios de los 70, cuando comenzaron a implantarse las variedades y técnicas de cultivo actualmente utilizadas.'',400,9,7);
INSERT INTO producto VALUES (N''FR-55'',N''Olivo Cipresino'',4,N'''',N''Frutales Talavera S.A'',N''Existen dos hipótesis sobre el origen del olivo, una que postula que proviene de las costas de Siria, Líbano e Israel y otra que considera que lo considera originario de Asia menor. La llegada a Europa probablemente tuvo lugar de mano de los Fenicios, en transito por Chipre, Creta, e Islas del Mar Egeo, pasando a Grecia y más tarde a Italia. Los primeros indicios de la presencia del olivo en las costas mediterráneas españolas coinciden con el dominio romano, aunque fueron posteriormente los árabes los que impulsaron su cultivo en Andalucía, convirtiendo a España en el primer país productor de aceite de oliva a nivel mundial.'',400,8,6);
INSERT INTO producto VALUES (N''FR-56'',N''Nectarina'',4,N'''',N''Frutales Talavera S.A'',N'''',400,8,6);
INSERT INTO producto VALUES (N''FR-57'',N''Kaki Rojo Brillante'',4,N'''',N''NaranjasValencianas.com'',N''De crecimiento algo lento los primeros años, llega a alcanzar hasta doce metros de altura o más, aunque en cultivo se prefiere algo más bajo (5-6). Tronco corto y copa extendida. Ramifica muy poco debido a la dominancia apical. Porte más o menos piramidal, aunque con la edad se hace más globoso.'',400,9,7);
INSERT INTO producto VALUES (N''FR-58'',N''Albaricoquero'',4,N''8/10'',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',200,11,8);
INSERT INTO producto VALUES (N''FR-59'',N''Albaricoquero'',4,N''10/12'',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',200,22,17);
INSERT INTO producto VALUES (N''FR-6'',N''Mandarino 2 años injerto'',4,N'''',N''Frutales Talavera S.A'',N'''',15,7,5);
INSERT INTO producto VALUES (N''FR-60'',N''Albaricoquero'',4,N''12/14'',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',200,32,25);
INSERT INTO producto VALUES (N''FR-61'',N''Albaricoquero'',4,N''14/16'',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',200,49,39);
INSERT INTO producto VALUES (N''FR-62'',N''Albaricoquero'',4,N''16/18'',N''Melocotones de Cieza S.A.'',N''árbol que puede pasar de los 6 m de altura, en la región mediterránea con ramas formando una copa redondeada. La corteza del tronco es pardo-violácea, agrietada; las ramas son rojizas y extendidas cuando jóvenes y las ramas secundarias son cortas, divergentes y escasas. Las yemas latentes son frecuentes especialmente sobre las ramas viejas.'',200,70,56);
INSERT INTO producto VALUES (N''FR-63'',N''Cerezo'',4,N''8/10'',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',300,11,8);
INSERT INTO producto VALUES (N''FR-64'',N''Cerezo'',4,N''10/12'',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',15,22,17);
INSERT INTO producto VALUES (N''FR-65'',N''Cerezo'',4,N''12/14'',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',200,32,25);
INSERT INTO producto VALUES (N''FR-66'',N''Cerezo'',4,N''14/16'',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',50,49,39);
INSERT INTO producto VALUES (N''FR-67'',N''Cerezo'',4,N''16/18'',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',50,70,56);
INSERT INTO producto VALUES (N''FR-68'',N''Cerezo'',4,N''18/20'',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',50,80,64);
INSERT INTO producto VALUES (N''FR-69'',N''Cerezo'',4,N''20/25'',N''Jerte Distribuciones S.L.'',N''Las principales especies de cerezo cultivadas en el mundo son el cerezo dulce (Prunus avium), el guindo (P. cerasus) y el cerezo \"Duke\", híbrido de los anteriores. Ambas especies son naturales del sureste de Europa y oeste de Asia. El cerezo dulce tuvo su origen probablemente en el mar Negro y en el mar Caspio, difundiéndose después hacia Europa y Asia, llevado por los pájaros y las migraciones humanas. Fue uno de los frutales más apreciados por los griegos y con el Imperio Romano se extendió a regiones muy diversas. En la actualidad, el cerezo se encuentra difundido por numerosas regiones y países del mundo con clima templado'',50,91,72);
INSERT INTO producto VALUES (N''FR-7'',N''Mandarino calibre 8/10'',4,N'''',N''Frutales Talavera S.A'',N'''',15,29,23);
INSERT INTO producto VALUES (N''FR-70'',N''Ciruelo'',4,N''8/10'',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',50,11,8);
INSERT INTO producto VALUES (N''FR-71'',N''Ciruelo'',4,N''10/12'',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',50,22,17);
INSERT INTO producto VALUES (N''FR-72'',N''Ciruelo'',4,N''12/14'',N''Frutales Talavera S.A'',N''árbol de tamaño mediano que alcanza una altura máxima de 5-6 m. Tronco de corteza pardo-azulada, brillante, lisa o agrietada longitudinalmente. Produce ramas alternas, pequeñas, delgadas, unas veces lisas, glabras y otras pubescentes y vellosas'',50,32,25);
INSERT INTO producto VALUES (N''FR-73'',N''Granado'',4,N''8/10'',N''Frutales Talavera S.A'',N''pequeño árbol caducifolio, a veces con porte arbustivo, de 3 a 6 m de altura, con el tronco retorcido. Madera dura y corteza escamosa de color grisáceo. Las ramitas jóvenes son más o menos cuadrangulares o angostas y de cuatro alas, posteriormente se vuelven redondas con corteza de color café grisáceo, la mayoría de las ramas, pero especialmente las pequeñas ramitas axilares, son en forma de espina o terminan en una espina aguda; la copa es extendida.'',50,13,10);
INSERT INTO producto VALUES (N''FR-74'',N''Granado'',4,N''10/12'',N''Frutales Talavera S.A'',N''pequeño árbol caducifolio, a veces con porte arbustivo, de 3 a 6 m de altura, con el tronco retorcido. Madera dura y corteza escamosa de color grisáceo. Las ramitas jóvenes son más o menos cuadrangulares o angostas y de cuatro alas, posteriormente se vuelven redondas con corteza de color café grisáceo, la mayoría de las ramas, pero especialmente las pequeñas ramitas axilares, son en forma de espina o terminan en una espina aguda; la copa es extendida.'',50,22,17);
INSERT INTO producto VALUES (N''FR-75'',N''Granado'',4,N''12/14'',N''Frutales Talavera S.A'',N''pequeño árbol caducifolio, a veces con porte arbustivo, de 3 a 6 m de altura, con el tronco retorcido. Madera dura y corteza escamosa de color grisáceo. Las ramitas jóvenes son más o menos cuadrangulares o angostas y de cuatro alas, posteriormente se vuelven redondas con corteza de color café grisáceo, la mayoría de las ramas, pero especialmente las pequeñas ramitas axilares, son en forma de espina o terminan en una espina aguda; la copa es extendida.'',50,32,25);
INSERT INTO producto VALUES (N''FR-76'',N''Granado'',4,N''14/16'',N''Frutales Talavera S.A'',N''pequeño árbol caducifolio, a veces con porte arbustivo, de 3 a 6 m de altura, con el tronco retorcido. Madera dura y corteza escamosa de color grisáceo. Las ramitas jóvenes son más o menos cuadrangulares o angostas y de cuatro alas, posteriormente se vuelven redondas con corteza de color café grisáceo, la mayoría de las ramas, pero especialmente las pequeñas ramitas axilares, son en forma de espina o terminan en una espina aguda; la copa es extendida.'',50,49,39);
INSERT INTO producto VALUES (N''FR-77'',N''Granado'',4,N''16/18'',N''Frutales Talavera S.A'',N''pequeño árbol caducifolio, a veces con porte arbustivo, de 3 a 6 m de altura, con el tronco retorcido. Madera dura y corteza escamosa de color grisáceo. Las ramitas jóvenes son más o menos cuadrangulares o angostas y de cuatro alas, posteriormente se vuelven redondas con corteza de color café grisáceo, la mayoría de las ramas, pero especialmente las pequeñas ramitas axilares, son en forma de espina o terminan en una espina aguda; la copa es extendida.'',50,70,56);
INSERT INTO producto VALUES (N''FR-78'',N''Higuera'',4,N''8/10'',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',50,15,12);
INSERT INTO producto VALUES (N''FR-79'',N''Higuera'',4,N''10/12'',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',50,22,17);
INSERT INTO producto VALUES (N''FR-8'',N''Limonero -Plantón joven'',4,N'''',N''NaranjasValencianas.com'',N''El limonero, pertenece al grupo de los cítricos, teniendo su origen hace unos 20 millones de años en el sudeste asiático. Fue introducido por los árabes en el área mediterránea entre los años 1.000 a 1.200, habiendo experimentando numerosas modificaciones debidas tanto a la selección natural mediante hibridaciones espontáneas como a las producidas por el'',15,6,4);
INSERT INTO producto VALUES (N''FR-80'',N''Higuera'',4,N''12/14'',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',50,32,25);
INSERT INTO producto VALUES (N''FR-81'',N''Higuera'',4,N''14/16'',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',50,49,39);
INSERT INTO producto VALUES (N''FR-82'',N''Higuera'',4,N''16/18'',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',50,70,56);
INSERT INTO producto VALUES (N''FR-83'',N''Higuera'',4,N''18/20'',N''Frutales Talavera S.A'',N''La higuera (Ficus carica L.) es un árbol típico de secano en los países mediterráneos. Su rusticidad y su fácil multiplicación hacen de la higuera un frutal muy apropiado para el cultivo extensivo.. Siempre ha sido considerado como árbol que no requiere cuidado alguno una vez plantado y arraigado, limitándose el hombre a recoger de él los frutos cuando maduran, unos para consumo en fresco y otros para conserva. Las únicas higueras con cuidados culturales esmerados, en muchas comarcas, son las brevales, por el interés económico de su primera cosecha, la de brevas.'',50,80,64);
INSERT INTO producto VALUES (N''FR-84'',N''Kaki'',4,N''8/10'',N''NaranjasValencianas.com'',N''De crecimiento algo lento los primeros años, llega a alcanzar hasta doce metros de altura o más, aunque en cultivo se prefiere algo más bajo (5-6). Tronco corto y copa extendida. Ramifica muy poco debido a la dominancia apical. Porte más o menos piramidal, aunque con la edad se hace más globoso.'',50,13,10);
INSERT INTO producto VALUES (N''FR-85'',N''Kaki'',4,N''16/18'',N''NaranjasValencianas.com'',N''De crecimiento algo lento los primeros años, llega a alcanzar hasta doce metros de altura o más, aunque en cultivo se prefiere algo más bajo (5-6). Tronco corto y copa extendida. Ramifica muy poco debido a la dominancia apical. Porte más o menos piramidal, aunque con la edad se hace más globoso.'',50,70,56);
INSERT INTO producto VALUES (N''FR-86'',N''Manzano'',4,N''8/10'',N''Frutales Talavera S.A'',N''alcanza como máximo 10 m. de altura y tiene una copa globosa. Tronco derecho que normalmente alcanza de 2 a 2,5 m. de altura, con corteza cubierta de lenticelas, lisa, adherida, de color ceniciento verdoso sobre los ramos y escamosa y gris parda sobre las partes viejas del árbol. Tiene una vida de unos 60-80 años. Las ramas se insertan en ángulo abierto sobre el tallo, de color verde oscuro, a veces tendiendo a negruzco o violáceo. Los brotes jóvenes terminan con frecuencia en una espina'',50,11,8);
INSERT INTO producto VALUES (N''FR-87'',N''Manzano'',4,N''10/12'',N''Frutales Talavera S.A'',N''alcanza como máximo 10 m. de altura y tiene una copa globosa. Tronco derecho que normalmente alcanza de 2 a 2,5 m. de altura, con corteza cubierta de lenticelas, lisa, adherida, de color ceniciento verdoso sobre los ramos y escamosa y gris parda sobre las partes viejas del árbol. Tiene una vida de unos 60-80 años. Las ramas se insertan en ángulo abierto sobre el tallo, de color verde oscuro, a veces tendiendo a negruzco o violáceo. Los brotes jóvenes terminan con frecuencia en una espina'',50,22,17);
INSERT INTO producto VALUES (N''FR-88'',N''Manzano'',4,N''12/14'',N''Frutales Talavera S.A'',N''alcanza como máximo 10 m. de altura y tiene una copa globosa. Tronco derecho que normalmente alcanza de 2 a 2,5 m. de altura, con corteza cubierta de lenticelas, lisa, adherida, de color ceniciento verdoso sobre los ramos y escamosa y gris parda sobre las partes viejas del árbol. Tiene una vida de unos 60-80 años. Las ramas se insertan en ángulo abierto sobre el tallo, de color verde oscuro, a veces tendiendo a negruzco o violáceo. Los brotes jóvenes terminan con frecuencia en una espina'',50,32,25);
INSERT INTO producto VALUES (N''FR-89'',N''Manzano'',4,N''14/16'',N''Frutales Talavera S.A'',N''alcanza como máximo 10 m. de altura y tiene una copa globosa. Tronco derecho que normalmente alcanza de 2 a 2,5 m. de altura, con corteza cubierta de lenticelas, lisa, adherida, de color ceniciento verdoso sobre los ramos y escamosa y gris parda sobre las partes viejas del árbol. Tiene una vida de unos 60-80 años. Las ramas se insertan en ángulo abierto sobre el tallo, de color verde oscuro, a veces tendiendo a negruzco o violáceo. Los brotes jóvenes terminan con frecuencia en una espina'',50,49,39);
INSERT INTO producto VALUES (N''FR-9'',N''Limonero calibre 8/10'',4,N'''',N''NaranjasValencianas.com'',N''El limonero, pertenece al grupo de los cítricos, teniendo su origen hace unos 20 millones de años en el sudeste asiático. Fue introducido por los árabes en el área mediterránea entre los años 1.000 a 1.200, habiendo experimentando numerosas modificaciones debidas tanto a la selección natural mediante hibridaciones espontáneas como a las producidas por el'',15,29,23);
INSERT INTO producto VALUES (N''FR-90'',N''Níspero'',4,N''16/18'',N''Frutales Talavera S.A'',N''Aunque originario del Sudeste de China, el níspero llegó a Europa procedente de Japón en el siglo XVIII como árbol ornamental. En el siglo XIX se inició el consumo de los frutos en toda el área mediterránea, donde se adaptó muy bien a las zonas de cultivo de los cítricos.El cultivo intensivo comenzó a desarrollarse a finales de los años 60 y principios de los 70, cuando comenzaron a implantarse las variedades y técnicas de cultivo actualmente utilizadas.'',50,70,56);
INSERT INTO producto VALUES (N''FR-91'',N''Níspero'',4,N''18/20'',N''Frutales Talavera S.A'',N''Aunque originario del Sudeste de China, el níspero llegó a Europa procedente de Japón en el siglo XVIII como árbol ornamental. En el siglo XIX se inició el consumo de los frutos en toda el área mediterránea, donde se adaptó muy bien a las zonas de cultivo de los cítricos.El cultivo intensivo comenzó a desarrollarse a finales de los años 60 y principios de los 70, cuando comenzaron a implantarse las variedades y técnicas de cultivo actualmente utilizadas.'',50,80,64);
INSERT INTO producto VALUES (N''FR-92'',N''Melocotonero'',4,N''8/10'',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',50,11,8);
INSERT INTO producto VALUES (N''FR-93'',N''Melocotonero'',4,N''10/12'',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',50,22,17);
INSERT INTO producto VALUES (N''FR-94'',N''Melocotonero'',4,N''12/14'',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',50,32,25);
INSERT INTO producto VALUES (N''FR-95'',N''Melocotonero'',4,N''14/16'',N''Melocotones de Cieza S.A.'',N''Árbol caducifolio de porte bajo con corteza lisa, de color ceniciento. Sus hojas son alargadas con el margen ligeramente aserrado, de color verde brillante, algo más claras por el envés. El melocotonero está muy arraigado en la cultura asiática.\r\nEn Japón, el noble heroe Momotaro, una especie de Cid japonés, nació del interior de un enorme melocotón que flotaba río abajo.\r\nEn China se piensa que comer melocotón confiere longevidad al ser humano, ya que formaba parte de la dieta de sus dioses inmortales.'',50,49,39);
INSERT INTO producto VALUES (N''FR-96'',N''Membrillero'',4,N''8/10'',N''Frutales Talavera S.A'',N''arbolito caducifolio de 4-6 m de altura con el tronco tortuoso y la corteza lisa, grisácea, que se desprende en escamas con la edad. Copa irregular, con ramas inermes, flexuosas, parduzcas, punteadas. Ramillas jóvenes tomentosas'',50,11,8);
INSERT INTO producto VALUES (N''FR-97'',N''Membrillero'',4,N''10/12'',N''Frutales Talavera S.A'',N''arbolito caducifolio de 4-6 m de altura con el tronco tortuoso y la corteza lisa, grisácea, que se desprende en escamas con la edad. Copa irregular, con ramas inermes, flexuosas, parduzcas, punteadas. Ramillas jóvenes tomentosas'',50,22,17);
INSERT INTO producto VALUES (N''FR-98'',N''Membrillero'',4,N''12/14'',N''Frutales Talavera S.A'',N''arbolito caducifolio de 4-6 m de altura con el tronco tortuoso y la corteza lisa, grisácea, que se desprende en escamas con la edad. Copa irregular, con ramas inermes, flexuosas, parduzcas, punteadas. Ramillas jóvenes tomentosas'',50,32,25);
INSERT INTO producto VALUES (N''FR-99'',N''Membrillero'',4,N''14/16'',N''Frutales Talavera S.A'',N''arbolito caducifolio de 4-6 m de altura con el tronco tortuoso y la corteza lisa, grisácea, que se desprende en escamas con la edad. Copa irregular, con ramas inermes, flexuosas, parduzcas, punteadas. Ramillas jóvenes tomentosas'',50,49,39);
INSERT INTO producto VALUES (N''OR-001'',N''Arbustos Mix Maceta'',5,N''40-60'',N''Valencia Garden Service'',N'''',25,5,4);
INSERT INTO producto VALUES (N''OR-100'',N''Mimosa Injerto CLASICA Dealbata '',5,N''100-110'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,12,9);
INSERT INTO producto VALUES (N''OR-101'',N''Expositor Mimosa Semilla Mix'',5,N''170-200'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,6,4);
INSERT INTO producto VALUES (N''OR-102'',N''Mimosa Semilla Bayleyana  '',5,N''170-200'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,6,4);
INSERT INTO producto VALUES (N''OR-103'',N''Mimosa Semilla Bayleyana   '',5,N''200-225'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,10,8);
INSERT INTO producto VALUES (N''OR-104'',N''Mimosa Semilla Cyanophylla    '',5,N''200-225'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,10,8);
INSERT INTO producto VALUES (N''OR-105'',N''Mimosa Semilla Espectabilis  '',5,N''160-170'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,6,4);
INSERT INTO producto VALUES (N''OR-106'',N''Mimosa Semilla Longifolia   '',5,N''200-225'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,10,8);
INSERT INTO producto VALUES (N''OR-107'',N''Mimosa Semilla Floribunda 4 estaciones'',5,N''120-140'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,6,4);
INSERT INTO producto VALUES (N''OR-108'',N''Abelia Floribunda'',5,N''35-45'',N''Viveros EL OASIS'',N'''',100,5,4);
INSERT INTO producto VALUES (N''OR-109'',N''Callistemom (Mix)'',5,N''35-45'',N''Viveros EL OASIS'',N''Limpitatubos. arbolito de 6-7 m de altura. Ramas flexibles y colgantes (de ahí lo de \"llorón\")..'',100,5,4);
INSERT INTO producto VALUES (N''OR-110'',N''Callistemom (Mix)'',5,N''40-60'',N''Viveros EL OASIS'',N''Limpitatubos. arbolito de 6-7 m de altura. Ramas flexibles y colgantes (de ahí lo de \"llorón\")..'',100,2,1);
INSERT INTO producto VALUES (N''OR-111'',N''Corylus Avellana \"Contorta\"'',5,N''35-45'',N''Viveros EL OASIS'',N'''',100,5,4);
INSERT INTO producto VALUES (N''OR-112'',N''Escallonia (Mix)'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-113'',N''Evonimus Emerald Gayeti'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-114'',N''Evonimus Pulchellus'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-115'',N''Forsytia Intermedia \"Lynwood\"'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,7,5);
INSERT INTO producto VALUES (N''OR-116'',N''Hibiscus Syriacus  \"Diana\" -Blanco Puro'',5,N''35-45'',N''Viveros EL OASIS'',N''Por su capacidad de soportar podas, pueden ser fácilmente moldeadas como bonsái en el transcurso de pocos años. Flores de muchos colores según la variedad, desde el blanco puro al rojo intenso, del amarillo al anaranjado. La flor apenas dura 1 día, pero continuamente aparecen nuevas y la floración se prolonga durante todo el periodo de crecimiento vegetativo.'',120,7,5);
INSERT INTO producto VALUES (N''OR-117'',N''Hibiscus Syriacus  \"Helene\" -Blanco-C.rojo'',5,N''35-45'',N''Viveros EL OASIS'',N''Por su capacidad de soportar podas, pueden ser fácilmente moldeadas como bonsái en el transcurso de pocos años. Flores de muchos colores según la variedad, desde el blanco puro al rojo intenso, del amarillo al anaranjado. La flor apenas dura 1 día, pero continuamente aparecen nuevas y la floración se prolonga durante todo el periodo de crecimiento vegetativo.'',120,7,5);
INSERT INTO producto VALUES (N''OR-118'',N''Hibiscus Syriacus \"Pink Giant\" Rosa'',5,N''35-45'',N''Viveros EL OASIS'',N''Por su capacidad de soportar podas, pueden ser fácilmente moldeadas como bonsái en el transcurso de pocos años. Flores de muchos colores según la variedad, desde el blanco puro al rojo intenso, del amarillo al anaranjado. La flor apenas dura 1 día, pero continuamente aparecen nuevas y la floración se prolonga durante todo el periodo de crecimiento vegetativo.'',120,7,5);
INSERT INTO producto VALUES (N''OR-119'',N''Laurus Nobilis Arbusto - Ramificado Bajo'',5,N''40-50'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-120'',N''Lonicera Nitida '',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-121'',N''Lonicera Nitida \"Maigrum\"'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-122'',N''Lonicera Pileata'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-123'',N''Philadelphus \"Virginal\"'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-124'',N''Prunus pisardii  '',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-125'',N''Viburnum Tinus \"Eve Price\"'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-126'',N''Weigelia \"Bristol Ruby\"'',5,N''35-45'',N''Viveros EL OASIS'',N'''',120,5,4);
INSERT INTO producto VALUES (N''OR-127'',N''Camelia japonica'',5,N''40-60'',N''Viveros EL OASIS'',N''Arbusto excepcional por su floración otoñal, invernal o primaveral. Flores: Las flores son solitarias, aparecen en el ápice de cada rama, y son con una corola simple o doble, y comprendiendo varios colores. Suelen medir unos 7-12 cm de diÃ metro y tienen 5 sépalos y 5 pétalos. Estambres numerosos unidos en la mitad o en 2/3 de su longitud.'',50,7,5);
INSERT INTO producto VALUES (N''OR-128'',N''Camelia japonica ejemplar'',5,N''200-250'',N''Viveros EL OASIS'',N''Arbusto excepcional por su floración otoñal, invernal o primaveral. Flores: Las flores son solitarias, aparecen en el ápice de cada rama, y son con una corola simple o doble, y comprendiendo varios colores. Suelen medir unos 7-12 cm de diÃ metro y tienen 5 sépalos y 5 pétalos. Estambres numerosos unidos en la mitad o en 2/3 de su longitud.'',50,98,78);
INSERT INTO producto VALUES (N''OR-129'',N''Camelia japonica ejemplar'',5,N''250-300'',N''Viveros EL OASIS'',N''Arbusto excepcional por su floración otoñal, invernal o primaveral. Flores: Las flores son solitarias, aparecen en el ápice de cada rama, y son con una corola simple o doble, y comprendiendo varios colores. Suelen medir unos 7-12 cm de diÃ metro y tienen 5 sépalos y 5 pétalos. Estambres numerosos unidos en la mitad o en 2/3 de su longitud.'',50,110,88);
INSERT INTO producto VALUES (N''OR-130'',N''Callistemom COPA'',5,N''110/120'',N''Viveros EL OASIS'',N''Limpitatubos. arbolito de 6-7 m de altura. Ramas flexibles y colgantes (de ahí lo de \"llorón\")..'',50,18,14);
INSERT INTO producto VALUES (N''OR-131'',N''Leptospermum formado PIRAMIDE'',5,N''80-100'',N''Viveros EL OASIS'',N'''',50,18,14);
INSERT INTO producto VALUES (N''OR-132'',N''Leptospermum COPA'',5,N''110/120'',N''Viveros EL OASIS'',N'''',50,18,14);
INSERT INTO producto VALUES (N''OR-133'',N''Nerium oleander-CALIDAD \"GARDEN\"'',5,N''40-45'',N''Viveros EL OASIS'',N'''',50,2,1);
INSERT INTO producto VALUES (N''OR-134'',N''Nerium Oleander Arbusto GRANDE'',5,N''160-200'',N''Viveros EL OASIS'',N'''',100,38,30);
INSERT INTO producto VALUES (N''OR-135'',N''Nerium oleander COPA  Calibre 6/8'',5,N''50-60'',N''Viveros EL OASIS'',N'''',100,5,4);
INSERT INTO producto VALUES (N''OR-136'',N''Nerium oleander ARBOL Calibre 8/10'',5,N''225-250'',N''Viveros EL OASIS'',N'''',100,18,14);
INSERT INTO producto VALUES (N''OR-137'',N''ROSAL TREPADOR'',5,N'''',N''Viveros EL OASIS'',N'''',100,4,3);
INSERT INTO producto VALUES (N''OR-138'',N''Camelia Blanco, Chrysler Rojo, Soraya Naranja, '',5,N'''',N''Viveros EL OASIS'',N'''',100,4,3);
INSERT INTO producto VALUES (N''OR-139'',N''Landora Amarillo, Rose Gaujard bicolor blanco-rojo'',5,N'''',N''Viveros EL OASIS'',N'''',100,4,3);
INSERT INTO producto VALUES (N''OR-140'',N''Kordes Perfect bicolor rojo-amarillo, Roundelay rojo fuerte'',5,N'''',N''Viveros EL OASIS'',N'''',100,4,3);
INSERT INTO producto VALUES (N''OR-141'',N''Pitimini rojo'',5,N'''',N''Viveros EL OASIS'',N'''',100,4,3);
INSERT INTO producto VALUES (N''OR-142'',N''Solanum Jazminoide'',5,N''150-160'',N''Viveros EL OASIS'',N'''',100,2,1);
INSERT INTO producto VALUES (N''OR-143'',N''Wisteria Sinensis  azul, rosa, blanca'',5,N'''',N''Viveros EL OASIS'',N'''',100,9,7);
INSERT INTO producto VALUES (N''OR-144'',N''Wisteria Sinensis INJERTADAS DECÃ“'',5,N''140-150'',N''Viveros EL OASIS'',N'''',100,12,9);
INSERT INTO producto VALUES (N''OR-145'',N''Bougamvillea Sanderiana Tutor'',5,N''80-100'',N''Viveros EL OASIS'',N'''',100,2,1);
INSERT INTO producto VALUES (N''OR-146'',N''Bougamvillea Sanderiana Tutor'',5,N''125-150'',N''Viveros EL OASIS'',N'''',100,4,3);
INSERT INTO producto VALUES (N''OR-147'',N''Bougamvillea Sanderiana Tutor'',5,N''180-200'',N''Viveros EL OASIS'',N'''',100,7,5);
INSERT INTO producto VALUES (N''OR-148'',N''Bougamvillea Sanderiana Espaldera'',5,N''45-50'',N''Viveros EL OASIS'',N'''',100,7,5);
INSERT INTO producto VALUES (N''OR-149'',N''Bougamvillea Sanderiana Espaldera'',5,N''140-150'',N''Viveros EL OASIS'',N'''',100,17,13);
INSERT INTO producto VALUES (N''OR-150'',N''Bougamvillea roja, naranja'',5,N''110-130'',N''Viveros EL OASIS'',N'''',100,2,1);
INSERT INTO producto VALUES (N''OR-151'',N''Bougamvillea Sanderiana, 3 tut. piramide'',5,N'''',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-152'',N''Expositor Árboles clima continental'',5,N''170-200'',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-153'',N''Expositor Árboles clima mediterráneo'',5,N''170-200'',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-154'',N''Expositor Árboles borde del mar'',5,N''170-200'',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-155'',N''Acer Negundo  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-156'',N''Acer platanoides  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',100,10,8);
INSERT INTO producto VALUES (N''OR-157'',N''Acer Pseudoplatanus '',5,N''200-225'',N''Viveros EL OASIS'',N'''',100,10,8);
INSERT INTO producto VALUES (N''OR-158'',N''Brachychiton Acerifolius  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-159'',N''Brachychiton Discolor  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-160'',N''Brachychiton Rupestris'',5,N''170-200'',N''Viveros EL OASIS'',N'''',100,10,8);
INSERT INTO producto VALUES (N''OR-161'',N''Cassia Corimbosa  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',100,6,4);
INSERT INTO producto VALUES (N''OR-162'',N''Cassia Corimbosa '',5,N''200-225'',N''Viveros EL OASIS'',N'''',100,10,8);
INSERT INTO producto VALUES (N''OR-163'',N''Chitalpa Summer Bells   '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-164'',N''Erytrina Kafra'',5,N''170-180'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-165'',N''Erytrina Kafra'',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-166'',N''Eucalyptus Citriodora  '',5,N''170-200'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-167'',N''Eucalyptus Ficifolia  '',5,N''170-200'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-168'',N''Eucalyptus Ficifolia   '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-169'',N''Hibiscus Syriacus  Var. Injertadas 1 Tallo '',5,N''170-200'',N''Viveros EL OASIS'',N'''',80,12,9);
INSERT INTO producto VALUES (N''OR-170'',N''Lagunaria Patersonii  '',5,N''140-150'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-171'',N''Lagunaria Patersonii   '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-172'',N''Lagunaria patersonii  calibre 8/10'',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,18,14);
INSERT INTO producto VALUES (N''OR-173'',N''Morus Alba  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-174'',N''Morus Alba  calibre 8/10'',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,18,14);
INSERT INTO producto VALUES (N''OR-175'',N''Platanus Acerifolia   '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-176'',N''Prunus pisardii  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-177'',N''Robinia Pseudoacacia Casque Rouge   '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,15,12);
INSERT INTO producto VALUES (N''OR-178'',N''Salix Babylonica  Pendula  '',5,N''170-200'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-179'',N''Sesbania Punicea   '',5,N''170-200'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-180'',N''Tamarix  Ramosissima Pink Cascade   '',5,N''170-200'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-181'',N''Tamarix  Ramosissima Pink Cascade   '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-182'',N''Tecoma Stands   '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-183'',N''Tecoma Stands  '',5,N''200-225'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-184'',N''Tipuana Tipu  '',5,N''170-200'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-185'',N''Pleioblastus distichus-Bambú enano'',5,N''15-20'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-186'',N''Sasa palmata '',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-187'',N''Sasa palmata '',5,N''40-45'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-188'',N''Sasa palmata '',5,N''50-60'',N''Viveros EL OASIS'',N'''',80,25,20);
INSERT INTO producto VALUES (N''OR-189'',N''Phylostachys aurea'',5,N''180-200'',N''Viveros EL OASIS'',N'''',80,22,17);
INSERT INTO producto VALUES (N''OR-190'',N''Phylostachys aurea'',5,N''250-300'',N''Viveros EL OASIS'',N'''',80,32,25);
INSERT INTO producto VALUES (N''OR-191'',N''Phylostachys Bambusa Spectabilis'',5,N''180-200'',N''Viveros EL OASIS'',N'''',80,24,19);
INSERT INTO producto VALUES (N''OR-192'',N''Phylostachys biseti'',5,N''160-170'',N''Viveros EL OASIS'',N'''',80,22,17);
INSERT INTO producto VALUES (N''OR-193'',N''Phylostachys biseti'',5,N''160-180'',N''Viveros EL OASIS'',N'''',80,20,16);
INSERT INTO producto VALUES (N''OR-194'',N''Pseudosasa japonica (Metake)'',5,N''225-250'',N''Viveros EL OASIS'',N'''',80,20,16);
INSERT INTO producto VALUES (N''OR-195'',N''Pseudosasa japonica (Metake) '',5,N''30-40'',N''Viveros EL OASIS'',N'''',80,6,4);
INSERT INTO producto VALUES (N''OR-196'',N''Cedrus Deodara '',5,N''80-100'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-197'',N''Cedrus Deodara \"Feeling Blue\" Novedad'',5,N''rastrero'',N''Viveros EL OASIS'',N'''',80,12,9);
INSERT INTO producto VALUES (N''OR-198'',N''Juniperus chinensis \"Blue Alps\"'',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,4,3);
INSERT INTO producto VALUES (N''OR-199'',N''Juniperus Chinensis Stricta'',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,4,3);
INSERT INTO producto VALUES (N''OR-200'',N''Juniperus horizontalis Wiltonii'',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,4,3);
INSERT INTO producto VALUES (N''OR-201'',N''Juniperus squamata \"Blue Star\"'',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,4,3);
INSERT INTO producto VALUES (N''OR-202'',N''Juniperus x media Phitzeriana verde'',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,4,3);
INSERT INTO producto VALUES (N''OR-203'',N''Pinus Canariensis'',5,N''80-100'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-204'',N''Pinus Halepensis'',5,N''160-180'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-205'',N''Pinus Pinea -Pino Piñonero'',5,N''70-80'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-206'',N''Thuja Esmeralda '',5,N''80-100'',N''Viveros EL OASIS'',N'''',80,5,4);
INSERT INTO producto VALUES (N''OR-207'',N''Tuja Occidentalis Woodwardii'',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,4,3);
INSERT INTO producto VALUES (N''OR-208'',N''Tuja orientalis \"Aurea nana\"'',5,N''20-30'',N''Viveros EL OASIS'',N'''',80,4,3);
INSERT INTO producto VALUES (N''OR-209'',N''Archontophoenix Cunninghamiana'',5,N''80 - 100'',N''Viveros EL OASIS'',N'''',80,10,8);
INSERT INTO producto VALUES (N''OR-210'',N''Beucarnea Recurvata'',5,N''130  - 150'',N''Viveros EL OASIS'',N'''',2,39,31);
INSERT INTO producto VALUES (N''OR-211'',N''Beucarnea Recurvata'',5,N''180 - 200'',N''Viveros EL OASIS'',N'''',5,59,47);
INSERT INTO producto VALUES (N''OR-212'',N''Bismarckia Nobilis'',5,N''200 - 220'',N''Viveros EL OASIS'',N'''',4,217,173);
INSERT INTO producto VALUES (N''OR-213'',N''Bismarckia Nobilis'',5,N''240 - 260'',N''Viveros EL OASIS'',N'''',4,266,212);
INSERT INTO producto VALUES (N''OR-214'',N''Brahea Armata'',5,N''45 - 60'',N''Viveros EL OASIS'',N'''',0,10,8);
INSERT INTO producto VALUES (N''OR-215'',N''Brahea Armata'',5,N''120 - 140'',N''Viveros EL OASIS'',N'''',100,112,89);
INSERT INTO producto VALUES (N''OR-216'',N''Brahea Edulis'',5,N''80 - 100'',N''Viveros EL OASIS'',N'''',100,19,15);
INSERT INTO producto VALUES (N''OR-217'',N''Brahea Edulis'',5,N''140 - 160'',N''Viveros EL OASIS'',N'''',100,64,51);
INSERT INTO producto VALUES (N''OR-218'',N''Butia Capitata'',5,N''70 - 90'',N''Viveros EL OASIS'',N'''',100,25,20);
INSERT INTO producto VALUES (N''OR-219'',N''Butia Capitata'',5,N''90 - 110'',N''Viveros EL OASIS'',N'''',100,29,23);
INSERT INTO producto VALUES (N''OR-220'',N''Butia Capitata'',5,N''90 - 120'',N''Viveros EL OASIS'',N'''',100,36,28);
INSERT INTO producto VALUES (N''OR-221'',N''Butia Capitata'',5,N''85 - 105'',N''Viveros EL OASIS'',N'''',100,59,47);
INSERT INTO producto VALUES (N''OR-222'',N''Butia Capitata'',5,N''130 - 150'',N''Viveros EL OASIS'',N'''',100,87,69);
INSERT INTO producto VALUES (N''OR-223'',N''Chamaerops Humilis'',5,N''40 - 45'',N''Viveros EL OASIS'',N'''',100,4,3);
INSERT INTO producto VALUES (N''OR-224'',N''Chamaerops Humilis'',5,N''50 - 60'',N''Viveros EL OASIS'',N'''',100,7,5);
INSERT INTO producto VALUES (N''OR-225'',N''Chamaerops Humilis'',5,N''70 - 90'',N''Viveros EL OASIS'',N'''',100,10,8);
INSERT INTO producto VALUES (N''OR-226'',N''Chamaerops Humilis'',5,N''115 - 130'',N''Viveros EL OASIS'',N'''',100,38,30);
INSERT INTO producto VALUES (N''OR-227'',N''Chamaerops Humilis'',5,N''130 - 150'',N''Viveros EL OASIS'',N'''',100,64,51);
INSERT INTO producto VALUES (N''OR-228'',N''Chamaerops Humilis \"Cerifera\"'',5,N''70 - 80'',N''Viveros EL OASIS'',N'''',100,32,25);
INSERT INTO producto VALUES (N''OR-229'',N''Chrysalidocarpus Lutescens -ARECA'',5,N''130 - 150'',N''Viveros EL OASIS'',N'''',100,22,17);
INSERT INTO producto VALUES (N''OR-230'',N''Cordyline Australis -DRACAENA'',5,N''190 - 210'',N''Viveros EL OASIS'',N'''',100,38,30);
INSERT INTO producto VALUES (N''OR-231'',N''Cycas Revoluta'',5,N''55 - 65'',N''Viveros EL OASIS'',N'''',100,15,12);
INSERT INTO producto VALUES (N''OR-232'',N''Cycas Revoluta'',5,N''80 - 90'',N''Viveros EL OASIS'',N'''',100,34,27);
INSERT INTO producto VALUES (N''OR-233'',N''Dracaena Drago'',5,N''60 - 70'',N''Viveros EL OASIS'',N'''',1,13,10);
INSERT INTO producto VALUES (N''OR-234'',N''Dracaena Drago'',5,N''130 - 150'',N''Viveros EL OASIS'',N'''',2,64,51);
INSERT INTO producto VALUES (N''OR-235'',N''Dracaena Drago'',5,N''150 - 175'',N''Viveros EL OASIS'',N'''',2,92,73);
INSERT INTO producto VALUES (N''OR-236'',N''Jubaea Chilensis'',5,N'''',N''Viveros EL OASIS'',N'''',100,49,39);
INSERT INTO producto VALUES (N''OR-237'',N''Livistonia Australis'',5,N''100 - 125'',N''Viveros EL OASIS'',N'''',50,19,15);
INSERT INTO producto VALUES (N''OR-238'',N''Livistonia Decipiens'',5,N''90 - 110'',N''Viveros EL OASIS'',N'''',50,19,15);
INSERT INTO producto VALUES (N''OR-239'',N''Livistonia Decipiens'',5,N''180 - 200'',N''Viveros EL OASIS'',N'''',50,49,39);
INSERT INTO producto VALUES (N''OR-240'',N''Phoenix Canariensis'',5,N''110 - 130'',N''Viveros EL OASIS'',N'''',50,6,4);
INSERT INTO producto VALUES (N''OR-241'',N''Phoenix Canariensis'',5,N''180 - 200'',N''Viveros EL OASIS'',N'''',50,19,15);
INSERT INTO producto VALUES (N''OR-242'',N''Rhaphis Excelsa'',5,N''80 - 100'',N''Viveros EL OASIS'',N'''',50,21,16);
INSERT INTO producto VALUES (N''OR-243'',N''Rhaphis Humilis'',5,N''150- 170'',N''Viveros EL OASIS'',N'''',50,64,51);
INSERT INTO producto VALUES (N''OR-244'',N''Sabal Minor'',5,N''60 - 75'',N''Viveros EL OASIS'',N'''',50,11,8);
INSERT INTO producto VALUES (N''OR-245'',N''Sabal Minor'',5,N''120 - 140'',N''Viveros EL OASIS'',N'''',50,34,27);
INSERT INTO producto VALUES (N''OR-246'',N''Trachycarpus Fortunei'',5,N''90 - 105'',N''Viveros EL OASIS'',N'''',50,18,14);
INSERT INTO producto VALUES (N''OR-247'',N''Trachycarpus Fortunei'',5,N''250-300'',N''Viveros EL OASIS'',N'''',2,462,369);
INSERT INTO producto VALUES (N''OR-248'',N''Washingtonia Robusta'',5,N''60 - 70'',N''Viveros EL OASIS'',N'''',15,3,2);
INSERT INTO producto VALUES (N''OR-249'',N''Washingtonia Robusta'',5,N''130 - 150'',N''Viveros EL OASIS'',N'''',15,5,4);
INSERT INTO producto VALUES (N''OR-250'',N''Yucca Jewel'',5,N''80 - 105'',N''Viveros EL OASIS'',N'''',15,10,8);
INSERT INTO producto VALUES (N''OR-251'',N''Zamia Furfuracaea'',5,N''90 - 110'',N''Viveros EL OASIS'',N'''',15,168,134);
INSERT INTO producto VALUES (N''OR-99'',N''Mimosa DEALBATA Gaulois Astier  '',5,N''200-225'',N''Viveros EL OASIS'',N''Acacia dealbata. Nombre común o vulgar: Mimosa fina, Mimosa, Mimosa común, Mimosa plateada, Aromo francés. Familia: Mimosaceae. Origen: Australia, Sureste, (N. G. del Sur y Victoria). Arbol de follaje persistente muy usado en parques por su atractiva floración amarilla hacia fines del invierno. Altura: de 3 a 10 metros generalmente. Crecimiento rápido. Follaje perenne de tonos plateados, muy ornamental. Sus hojas son de textura fina, de color verde y sus flores amarillas que aparecen en racimos grandes. Florece de Enero a Marzo (Hemisferio Norte). Legumbre de 5-9 cm de longitud, recta o ligeramente curvada, con los bordes algo constreñidos entre las semillas, que se disponen en el fruto longitudinalmente...'',100,14,11);

INSERT INTO detalle_pedido VALUES (1,87,10,70,3);
INSERT INTO detalle_pedido VALUES (1,151,40,4,1);
INSERT INTO detalle_pedido VALUES (1,165,25,4,2);
INSERT INTO detalle_pedido VALUES (1,265,15,19,4);
INSERT INTO detalle_pedido VALUES (1,276,23,14,5);
INSERT INTO detalle_pedido VALUES (2,57,3,29,6);
INSERT INTO detalle_pedido VALUES (2,58,7,8,7);
INSERT INTO detalle_pedido VALUES (2,164,50,4,3);
INSERT INTO detalle_pedido VALUES (2,165,20,5,2);
INSERT INTO detalle_pedido VALUES (2,183,12,6,5);
INSERT INTO detalle_pedido VALUES (2,251,67,64,1);
INSERT INTO detalle_pedido VALUES (2,271,5,462,4);
INSERT INTO detalle_pedido VALUES (3,66,120,9,6);
INSERT INTO detalle_pedido VALUES (3,146,32,5,4);
INSERT INTO detalle_pedido VALUES (3,147,11,5,5);
INSERT INTO detalle_pedido VALUES (3,237,30,266,1);
INSERT INTO detalle_pedido VALUES (3,241,15,65,2);
INSERT INTO detalle_pedido VALUES (3,242,24,25,3);
INSERT INTO detalle_pedido VALUES (4,48,12,8,7);
INSERT INTO detalle_pedido VALUES (4,51,42,8,6);
INSERT INTO detalle_pedido VALUES (4,58,42,9,8);
INSERT INTO detalle_pedido VALUES (4,176,3,6,5);
INSERT INTO detalle_pedido VALUES (4,179,4,6,3);
INSERT INTO detalle_pedido VALUES (4,180,17,9,4);
INSERT INTO detalle_pedido VALUES (4,181,38,10,2);
INSERT INTO detalle_pedido VALUES (4,246,21,59,1);
INSERT INTO detalle_pedido VALUES (8,23,3,11,1);
INSERT INTO detalle_pedido VALUES (8,25,1,32,2);
INSERT INTO detalle_pedido VALUES (8,26,10,100,3);
INSERT INTO detalle_pedido VALUES (9,5,80,1,3);
INSERT INTO detalle_pedido VALUES (9,12,450,1,2);
INSERT INTO detalle_pedido VALUES (9,23,80,8,1);
INSERT INTO detalle_pedido VALUES (9,89,15,91,2);
INSERT INTO detalle_pedido VALUES (10,104,5,70,2);
INSERT INTO detalle_pedido VALUES (10,114,30,75,1);
INSERT INTO detalle_pedido VALUES (10,258,5,64,3);
INSERT INTO detalle_pedido VALUES (11,10,180,1,3);
INSERT INTO detalle_pedido VALUES (11,271,80,8,1);
INSERT INTO detalle_pedido VALUES (12,13,290,1,1);
INSERT INTO detalle_pedido VALUES (13,1,5,14,1);
INSERT INTO detalle_pedido VALUES (13,2,12,14,2);
INSERT INTO detalle_pedido VALUES (13,26,5,100,3);
INSERT INTO detalle_pedido VALUES (14,17,8,11,2);
INSERT INTO detalle_pedido VALUES (14,28,13,57,1);
INSERT INTO detalle_pedido VALUES (15,106,4,13,3);
INSERT INTO detalle_pedido VALUES (15,125,2,6,2);
INSERT INTO detalle_pedido VALUES (15,180,6,10,1);
INSERT INTO detalle_pedido VALUES (15,227,9,10,4);
INSERT INTO detalle_pedido VALUES (16,4,12,12,1);
INSERT INTO detalle_pedido VALUES (16,53,10,9,2);
INSERT INTO detalle_pedido VALUES (17,1,5,14,1);
INSERT INTO detalle_pedido VALUES (17,3,5,12,3);
INSERT INTO detalle_pedido VALUES (17,54,5,9,2);
INSERT INTO detalle_pedido VALUES (17,84,5,22,4);
INSERT INTO detalle_pedido VALUES (17,160,5,18,5);
INSERT INTO detalle_pedido VALUES (18,3,4,12,2);
INSERT INTO detalle_pedido VALUES (18,38,2,4,1);
INSERT INTO detalle_pedido VALUES (18,183,10,6,3);
INSERT INTO detalle_pedido VALUES (19,4,9,12,5);
INSERT INTO detalle_pedido VALUES (19,39,6,8,4);
INSERT INTO detalle_pedido VALUES (19,96,1,32,2);
INSERT INTO detalle_pedido VALUES (19,106,5,13,1);
INSERT INTO detalle_pedido VALUES (19,232,20,4,3);
INSERT INTO detalle_pedido VALUES (20,1,14,14,1);
INSERT INTO detalle_pedido VALUES (20,4,8,12,2);
INSERT INTO detalle_pedido VALUES (21,2,5,14,3);
INSERT INTO detalle_pedido VALUES (21,33,22,4,1);
INSERT INTO detalle_pedido VALUES (21,72,3,8,2);
INSERT INTO detalle_pedido VALUES (22,264,1,6,1);
INSERT INTO detalle_pedido VALUES (23,6,110,1,4);
INSERT INTO detalle_pedido VALUES (23,24,50,22,3);
INSERT INTO detalle_pedido VALUES (23,107,4,70,2);
INSERT INTO detalle_pedido VALUES (23,273,30,5,1);
INSERT INTO detalle_pedido VALUES (24,3,3,15,1);
INSERT INTO detalle_pedido VALUES (24,15,4,7,4);
INSERT INTO detalle_pedido VALUES (24,39,2,7,2);
INSERT INTO detalle_pedido VALUES (24,265,10,20,3);
INSERT INTO detalle_pedido VALUES (25,98,15,69,1);
INSERT INTO detalle_pedido VALUES (25,112,4,30,3);
INSERT INTO detalle_pedido VALUES (25,117,10,30,2);
INSERT INTO detalle_pedido VALUES (26,30,9,25,3);
INSERT INTO detalle_pedido VALUES (26,212,4,25,1);
INSERT INTO detalle_pedido VALUES (26,242,14,25,2);
INSERT INTO detalle_pedido VALUES (27,125,22,6,2);
INSERT INTO detalle_pedido VALUES (27,126,22,6,3);
INSERT INTO detalle_pedido VALUES (27,210,40,6,1);
INSERT INTO detalle_pedido VALUES (28,26,8,99,3);
INSERT INTO detalle_pedido VALUES (28,237,3,266,2);
INSERT INTO detalle_pedido VALUES (28,271,1,462,1);
INSERT INTO detalle_pedido VALUES (29,104,4,70,4);
INSERT INTO detalle_pedido VALUES (29,112,4,28,1);
INSERT INTO detalle_pedido VALUES (29,117,20,31,5);
INSERT INTO detalle_pedido VALUES (29,153,2,111,2);
INSERT INTO detalle_pedido VALUES (29,184,10,9,3);
INSERT INTO detalle_pedido VALUES (30,8,10,1,6);
INSERT INTO detalle_pedido VALUES (30,25,2,32,2);
INSERT INTO detalle_pedido VALUES (30,27,2,19,3);
INSERT INTO detalle_pedido VALUES (30,93,4,31,5);
INSERT INTO detalle_pedido VALUES (30,111,10,45,1);
INSERT INTO detalle_pedido VALUES (30,144,5,5,4);
INSERT INTO detalle_pedido VALUES (31,13,25,2,3);
INSERT INTO detalle_pedido VALUES (31,19,1,20,1);
INSERT INTO detalle_pedido VALUES (31,57,6,29,2);
INSERT INTO detalle_pedido VALUES (32,1,1,14,4);
INSERT INTO detalle_pedido VALUES (32,2,4,15,5);
INSERT INTO detalle_pedido VALUES (32,3,1,15,3);
INSERT INTO detalle_pedido VALUES (32,152,29,100,2);
INSERT INTO detalle_pedido VALUES (32,217,5,20,1);
INSERT INTO detalle_pedido VALUES (33,32,423,2,4);
INSERT INTO detalle_pedido VALUES (33,45,120,8,3);
INSERT INTO detalle_pedido VALUES (33,238,212,10,2);
INSERT INTO detalle_pedido VALUES (33,271,150,462,1);
INSERT INTO detalle_pedido VALUES (34,46,56,7,4);
INSERT INTO detalle_pedido VALUES (34,90,12,29,3);
INSERT INTO detalle_pedido VALUES (34,196,20,18,1);
INSERT INTO detalle_pedido VALUES (34,198,24,18,2);
INSERT INTO detalle_pedido VALUES (35,2,12,14,4);
INSERT INTO detalle_pedido VALUES (35,65,55,8,3);
INSERT INTO detalle_pedido VALUES (35,189,3,10,2);
INSERT INTO detalle_pedido VALUES (35,205,36,10,1);
INSERT INTO detalle_pedido VALUES (35,249,72,10,5);
INSERT INTO detalle_pedido VALUES (36,4,4,12,2);
INSERT INTO detalle_pedido VALUES (36,15,2,7,3);
INSERT INTO detalle_pedido VALUES (36,171,6,7,4);
INSERT INTO detalle_pedido VALUES (36,227,1,12,5);
INSERT INTO detalle_pedido VALUES (36,276,15,13,1);
INSERT INTO detalle_pedido VALUES (37,22,4,70,1);
INSERT INTO detalle_pedido VALUES (37,76,203,8,2);
INSERT INTO detalle_pedido VALUES (37,200,38,10,3);
INSERT INTO detalle_pedido VALUES (38,1,5,14,1);
INSERT INTO detalle_pedido VALUES (38,2,2,14,2);
INSERT INTO detalle_pedido VALUES (39,3,3,12,1);
INSERT INTO detalle_pedido VALUES (39,4,6,12,2);
INSERT INTO detalle_pedido VALUES (40,5,4,1,1);
INSERT INTO detalle_pedido VALUES (40,6,8,1,2);
INSERT INTO detalle_pedido VALUES (41,7,5,1,1);
INSERT INTO detalle_pedido VALUES (41,8,5,1,2);
INSERT INTO detalle_pedido VALUES (42,9,3,1,1);
INSERT INTO detalle_pedido VALUES (42,10,1,1,2);
INSERT INTO detalle_pedido VALUES (43,11,9,1,1);
INSERT INTO detalle_pedido VALUES (44,12,5,1,1);
INSERT INTO detalle_pedido VALUES (45,13,6,1,1);
INSERT INTO detalle_pedido VALUES (45,14,4,1,2);
INSERT INTO detalle_pedido VALUES (46,15,4,7,1);
INSERT INTO detalle_pedido VALUES (46,16,8,7,2);
INSERT INTO detalle_pedido VALUES (47,17,9,11,1);
INSERT INTO detalle_pedido VALUES (47,18,5,13,2);
INSERT INTO detalle_pedido VALUES (48,19,1,18,1);
INSERT INTO detalle_pedido VALUES (48,20,1,25,2);
INSERT INTO detalle_pedido VALUES (48,258,50,64,1);
INSERT INTO detalle_pedido VALUES (48,260,45,49,2);
INSERT INTO detalle_pedido VALUES (48,261,50,19,3);
INSERT INTO detalle_pedido VALUES (49,228,50,10,1);
INSERT INTO detalle_pedido VALUES (49,229,10,10,2);
INSERT INTO detalle_pedido VALUES (49,230,5,5,3);
INSERT INTO detalle_pedido VALUES (50,249,12,10,1);
INSERT INTO detalle_pedido VALUES (50,250,15,38,2);
INSERT INTO detalle_pedido VALUES (50,251,44,64,3);
INSERT INTO detalle_pedido VALUES (51,233,50,10,1);
INSERT INTO detalle_pedido VALUES (51,234,80,39,2);
INSERT INTO detalle_pedido VALUES (51,235,70,59,3);
INSERT INTO detalle_pedido VALUES (53,35,1,7,1);
INSERT INTO detalle_pedido VALUES (53,107,1,70,3);
INSERT INTO detalle_pedido VALUES (53,108,2,11,2);
INSERT INTO detalle_pedido VALUES (53,140,6,7,4);
INSERT INTO detalle_pedido VALUES (54,1,3,14,3);
INSERT INTO detalle_pedido VALUES (54,17,45,10,2);
INSERT INTO detalle_pedido VALUES (54,33,5,4,1);
INSERT INTO detalle_pedido VALUES (54,100,3,22,4);
INSERT INTO detalle_pedido VALUES (54,140,8,7,6);
INSERT INTO detalle_pedido VALUES (54,147,3,5,5);
INSERT INTO detalle_pedido VALUES (54,192,2,10,7);
INSERT INTO detalle_pedido VALUES (55,139,9,7,1);
INSERT INTO detalle_pedido VALUES (55,237,2,266,2);
INSERT INTO detalle_pedido VALUES (55,251,6,64,5);
INSERT INTO detalle_pedido VALUES (55,267,2,64,4);
INSERT INTO detalle_pedido VALUES (55,271,1,462,3);
INSERT INTO detalle_pedido VALUES (56,153,1,115,5);
INSERT INTO detalle_pedido VALUES (56,154,10,18,6);
INSERT INTO detalle_pedido VALUES (56,203,1,6,3);
INSERT INTO detalle_pedido VALUES (56,220,3,10,4);
INSERT INTO detalle_pedido VALUES (56,231,4,4,2);
INSERT INTO detalle_pedido VALUES (56,274,3,10,1);
INSERT INTO detalle_pedido VALUES (57,89,6,91,4);
INSERT INTO detalle_pedido VALUES (57,103,3,49,3);
INSERT INTO detalle_pedido VALUES (57,106,2,13,1);
INSERT INTO detalle_pedido VALUES (57,117,6,9,2);
INSERT INTO detalle_pedido VALUES (58,126,65,18,3);
INSERT INTO detalle_pedido VALUES (58,163,80,4,1);
INSERT INTO detalle_pedido VALUES (58,196,69,15,2);
INSERT INTO detalle_pedido VALUES (58,201,150,15,4);
INSERT INTO detalle_pedido VALUES (74,87,15,70,1);
INSERT INTO detalle_pedido VALUES (74,251,34,64,2);
INSERT INTO detalle_pedido VALUES (74,271,42,8,3);
INSERT INTO detalle_pedido VALUES (75,10,60,1,2);
INSERT INTO detalle_pedido VALUES (75,109,24,22,3);
INSERT INTO detalle_pedido VALUES (75,181,46,10,1);
INSERT INTO detalle_pedido VALUES (76,13,250,1,5);
INSERT INTO detalle_pedido VALUES (76,100,40,22,3);
INSERT INTO detalle_pedido VALUES (76,109,24,22,4);
INSERT INTO detalle_pedido VALUES (76,117,35,9,1);
INSERT INTO detalle_pedido VALUES (76,220,25,10,2);
INSERT INTO detalle_pedido VALUES (77,3,34,12,2);
INSERT INTO detalle_pedido VALUES (77,4,15,12,1);
INSERT INTO detalle_pedido VALUES (78,72,25,8,2);
INSERT INTO detalle_pedido VALUES (78,107,56,70,3);
INSERT INTO detalle_pedido VALUES (78,181,42,10,4);
INSERT INTO detalle_pedido VALUES (78,232,30,4,1);
INSERT INTO detalle_pedido VALUES (79,264,50,6,1);
INSERT INTO detalle_pedido VALUES (80,26,40,100,3);
INSERT INTO detalle_pedido VALUES (80,53,47,9,2);
INSERT INTO detalle_pedido VALUES (80,160,75,18,1);
INSERT INTO detalle_pedido VALUES (81,232,30,4,1);
INSERT INTO detalle_pedido VALUES (82,251,34,64,1);
INSERT INTO detalle_pedido VALUES (83,232,30,4,1);
INSERT INTO detalle_pedido VALUES (89,25,3,32,2);
INSERT INTO detalle_pedido VALUES (89,46,15,7,6);
INSERT INTO detalle_pedido VALUES (89,60,12,8,4);
INSERT INTO detalle_pedido VALUES (89,86,5,49,1);
INSERT INTO detalle_pedido VALUES (89,109,4,22,3);
INSERT INTO detalle_pedido VALUES (89,181,8,10,5);
INSERT INTO detalle_pedido VALUES (90,5,19,1,1);
INSERT INTO detalle_pedido VALUES (90,6,10,1,2);
INSERT INTO detalle_pedido VALUES (90,7,12,1,3);
INSERT INTO detalle_pedido VALUES (91,17,52,11,1);
INSERT INTO detalle_pedido VALUES (91,18,14,13,2);
INSERT INTO detalle_pedido VALUES (91,19,35,18,3);
INSERT INTO detalle_pedido VALUES (92,25,12,23,1);
INSERT INTO detalle_pedido VALUES (92,26,20,100,2);
INSERT INTO detalle_pedido VALUES (92,27,30,21,3);
INSERT INTO detalle_pedido VALUES (93,73,25,9,1);
INSERT INTO detalle_pedido VALUES (93,77,51,11,2);
INSERT INTO detalle_pedido VALUES (93,80,3,32,3);
INSERT INTO detalle_pedido VALUES (94,1,12,14,1);
INSERT INTO detalle_pedido VALUES (94,26,33,100,3);
INSERT INTO detalle_pedido VALUES (94,57,79,29,2);
INSERT INTO detalle_pedido VALUES (95,16,9,7,2);
INSERT INTO detalle_pedido VALUES (95,96,6,32,1);
INSERT INTO detalle_pedido VALUES (95,104,5,70,3);
INSERT INTO detalle_pedido VALUES (96,61,6,8,1);
INSERT INTO detalle_pedido VALUES (96,79,16,7,4);
INSERT INTO detalle_pedido VALUES (96,92,10,22,3);
INSERT INTO detalle_pedido VALUES (96,113,4,70,2);
INSERT INTO detalle_pedido VALUES (97,59,12,8,1);
INSERT INTO detalle_pedido VALUES (97,73,14,9,2);
INSERT INTO detalle_pedido VALUES (97,180,10,10,3);
INSERT INTO detalle_pedido VALUES (98,50,14,8,4);
INSERT INTO detalle_pedido VALUES (98,75,16,8,3);
INSERT INTO detalle_pedido VALUES (98,80,8,32,1);
INSERT INTO detalle_pedido VALUES (98,101,18,6,5);
INSERT INTO detalle_pedido VALUES (98,107,6,70,2);
INSERT INTO detalle_pedido VALUES (99,181,15,10,2);
INSERT INTO detalle_pedido VALUES (99,251,30,64,1);
INSERT INTO detalle_pedido VALUES (100,109,20,22,1);
INSERT INTO detalle_pedido VALUES (100,117,40,9,2);
INSERT INTO detalle_pedido VALUES (101,10,50,1,1);
INSERT INTO detalle_pedido VALUES (101,13,159,1,2);
INSERT INTO detalle_pedido VALUES (102,3,32,12,2);
INSERT INTO detalle_pedido VALUES (102,4,23,12,1);
INSERT INTO detalle_pedido VALUES (103,72,12,8,2);
INSERT INTO detalle_pedido VALUES (103,232,52,4,1);
INSERT INTO detalle_pedido VALUES (104,107,9,70,1);
INSERT INTO detalle_pedido VALUES (104,181,113,10,2);
INSERT INTO detalle_pedido VALUES (105,251,21,64,2);
INSERT INTO detalle_pedido VALUES (105,264,27,6,1);
INSERT INTO detalle_pedido VALUES (106,13,231,1,1);
INSERT INTO detalle_pedido VALUES (106,160,47,18,2);
INSERT INTO detalle_pedido VALUES (107,4,143,12,2);
INSERT INTO detalle_pedido VALUES (107,26,15,100,1);
INSERT INTO detalle_pedido VALUES (108,72,53,8,1);
INSERT INTO detalle_pedido VALUES (108,232,59,4,2);
INSERT INTO detalle_pedido VALUES (109,38,8,4,5);
INSERT INTO detalle_pedido VALUES (109,53,12,9,3);
INSERT INTO detalle_pedido VALUES (109,63,14,8,4);
INSERT INTO detalle_pedido VALUES (109,128,20,10,1);
INSERT INTO detalle_pedido VALUES (109,143,10,5,2);
INSERT INTO detalle_pedido VALUES (109,149,3,5,6);
INSERT INTO detalle_pedido VALUES (109,154,2,18,7);
INSERT INTO detalle_pedido VALUES (110,14,6,1,3);
INSERT INTO detalle_pedido VALUES (110,15,14,7,1);
INSERT INTO detalle_pedido VALUES (110,31,1,45,2);
INSERT INTO detalle_pedido VALUES (115,2,5,14,1);
INSERT INTO detalle_pedido VALUES (115,5,32,1,2);
INSERT INTO detalle_pedido VALUES (115,9,18,1,5);
INSERT INTO detalle_pedido VALUES (115,50,13,8,3);
INSERT INTO detalle_pedido VALUES (115,224,10,4,4);
INSERT INTO detalle_pedido VALUES (114,99,2,15,1);
INSERT INTO detalle_pedido VALUES (114,102,1,32,3);
INSERT INTO detalle_pedido VALUES (114,170,17,4,2);
INSERT INTO detalle_pedido VALUES (114,203,4,6,4);
INSERT INTO detalle_pedido VALUES (110,8,15,1,1);
INSERT INTO detalle_pedido VALUES (110,174,18,2,2);
INSERT INTO detalle_pedido VALUES (52,87,10,70,1);
INSERT INTO detalle_pedido VALUES (59,87,10,70,1);
INSERT INTO detalle_pedido VALUES (60,87,10,70,1);
INSERT INTO detalle_pedido VALUES (61,87,10,70,1);
INSERT INTO detalle_pedido VALUES (62,87,10,70,1);
INSERT INTO detalle_pedido VALUES (63,87,10,70,1);
INSERT INTO detalle_pedido VALUES (64,87,10,70,1);
INSERT INTO detalle_pedido VALUES (65,87,10,70,1);
INSERT INTO detalle_pedido VALUES (66,87,10,70,1);
INSERT INTO detalle_pedido VALUES (67,87,10,70,1);
INSERT INTO detalle_pedido VALUES (68,87,10,70,1);
INSERT INTO detalle_pedido VALUES (111,87,10,70,1);
INSERT INTO detalle_pedido VALUES (112,87,10,70,1);
INSERT INTO detalle_pedido VALUES (113,87,10,70,1);
INSERT INTO detalle_pedido VALUES (114,87,10,70,1);
INSERT INTO detalle_pedido VALUES (115,87,10,70,1);
INSERT INTO detalle_pedido VALUES (108,87,10,70,1);
INSERT INTO detalle_pedido VALUES (109,87,10,70,1);
INSERT INTO detalle_pedido VALUES (110,87,10,70,1);
INSERT INTO detalle_pedido VALUES (101,87,10,70,1);
INSERT INTO detalle_pedido VALUES (103,87,10,70,1);
INSERT INTO detalle_pedido VALUES (104,87,10,70,1);
INSERT INTO detalle_pedido VALUES (105,87,10,70,1);
INSERT INTO detalle_pedido VALUES (102,87,10,70,1);
INSERT INTO detalle_pedido VALUES (101,87,10,70,1);
INSERT INTO detalle_pedido VALUES (100,87,10,70,1);


INSERT INTO pago VALUES (1,N''PayPal'',N''ak-std-000001'',N''2008-11-10'',2000);
INSERT INTO pago VALUES (1,N''PayPal'',N''ak-std-000002'',N''2008-12-10'',2000);
INSERT INTO pago VALUES (3,N''PayPal'',N''ak-std-000003'',N''2009-01-16'',5000);
INSERT INTO pago VALUES (3,N''PayPal'',N''ak-std-000004'',N''2009-02-16'',5000);
INSERT INTO pago VALUES (3,N''PayPal'',N''ak-std-000005'',N''2009-02-19'',926);
INSERT INTO pago VALUES (4,N''PayPal'',N''ak-std-000006'',N''2007-01-08'',20000);
INSERT INTO pago VALUES (4,N''PayPal'',N''ak-std-000007'',N''2007-01-08'',20000);
INSERT INTO pago VALUES (4,N''PayPal'',N''ak-std-000008'',N''2007-01-08'',20000);
INSERT INTO pago VALUES (4,N''PayPal'',N''ak-std-000009'',N''2007-01-08'',20000);
INSERT INTO pago VALUES (4,N''PayPal'',N''ak-std-000010'',N''2007-01-08'',1849);
INSERT INTO pago VALUES (5,N''Transferencia'',N''ak-std-000011'',N''2006-01-18'',23794);
INSERT INTO pago VALUES (7,N''Cheque'',N''ak-std-000012'',N''2009-01-13'',2390);
INSERT INTO pago VALUES (9,N''PayPal'',N''ak-std-000013'',N''2009-01-06'',929);
INSERT INTO pago VALUES (13,N''PayPal'',N''ak-std-000014'',N''2008-08-04'',2246);
INSERT INTO pago VALUES (14,N''PayPal'',N''ak-std-000015'',N''2008-07-15'',4160);
INSERT INTO pago VALUES (15,N''PayPal'',N''ak-std-000016'',N''2009-01-15'',2081);
INSERT INTO pago VALUES (15,N''PayPal'',N''ak-std-000035'',N''2009-02-15'',10000);
INSERT INTO pago VALUES (16,N''PayPal'',N''ak-std-000017'',N''2009-02-16'',4399);
INSERT INTO pago VALUES (19,N''PayPal'',N''ak-std-000018'',N''2009-03-06'',232);
INSERT INTO pago VALUES (23,N''PayPal'',N''ak-std-000019'',N''2009-03-26'',272);
INSERT INTO pago VALUES (26,N''PayPal'',N''ak-std-000020'',N''2008-03-18'',18846);
INSERT INTO pago VALUES (27,N''PayPal'',N''ak-std-000021'',N''2009-02-08'',10972);
INSERT INTO pago VALUES (28,N''PayPal'',N''ak-std-000022'',N''2009-01-13'',8489);
INSERT INTO pago VALUES (30,N''PayPal'',N''ak-std-000024'',N''2009-01-16'',7863);
INSERT INTO pago VALUES (35,N''PayPal'',N''ak-std-000025'',N''2007-10-06'',3321);
INSERT INTO pago VALUES (36,N''PayPal'',N''ak-std-000026'',N''2006-05-26'',1171);
COMMIT;');
