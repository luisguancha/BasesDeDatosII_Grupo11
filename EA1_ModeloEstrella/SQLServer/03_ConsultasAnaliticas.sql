USE jardineria;
GO
-- 1. Producto más vendido = mayor cantidad de unidades en pedidos entregados.
-- TOP WITH TIES conserva todos los ganadores si hay empate.
SELECT TOP (1) WITH TIES p.id_producto_origen,p.codigo_producto,p.nombre_producto,
 SUM(f.cantidad) AS unidades_vendidas
FROM dm.vwVentasEntregadas f
JOIN dm.DimProducto p ON p.producto_key=f.producto_key
GROUP BY p.id_producto_origen,p.codigo_producto,p.nombre_producto
ORDER BY SUM(f.cantidad) DESC;

-- 2. Categoría con más productos = referencias distintas en todo el catálogo.
-- Consultar la dimensión completa incluye los productos que nunca se vendieron.
SELECT TOP (1) WITH TIES id_categoria_origen,categoria,
 COUNT(DISTINCT id_producto_origen) AS productos_catalogo
FROM dm.DimProducto
GROUP BY id_categoria_origen,categoria
ORDER BY COUNT(DISTINCT id_producto_origen) DESC;

-- 3. Año con más ventas = mayor importe de pedidos entregados,
-- atribuido al año de la fecha del pedido. No es ingreso contable ni recaudo.
SELECT TOP (1) WITH TIES t.anio,SUM(f.importe_linea) AS importe_ventas
FROM dm.vwVentasEntregadas f
JOIN dm.DimTiempo t ON t.tiempo_key=f.tiempo_key
GROUP BY t.anio ORDER BY SUM(f.importe_linea) DESC;

-- Complemento: comparar importe, unidades y número de pedidos por año.
SELECT t.anio,COUNT(DISTINCT f.id_pedido) pedidos_con_detalle,
 SUM(f.cantidad) unidades,SUM(f.importe_linea) importe
FROM dm.vwVentasEntregadas f JOIN dm.DimTiempo t ON t.tiempo_key=f.tiempo_key
GROUP BY t.anio ORDER BY t.anio;

-- Control: solicitudes de todos los estados, para no confundirlas con ventas.
SELECT e.estado,COUNT(*) lineas,SUM(f.cantidad) unidades,SUM(f.importe_linea) importe
FROM dm.FactVentas f JOIN dm.DimEstado e ON e.estado_key=f.estado_key
GROUP BY e.estado ORDER BY e.estado;
