-- Correcciones de resultados de la entrega 1 con la fuente EA2 corregida.
-- Ventas: pedidos Entregado; año: fecha_pedido; producto: unidades.
USE jardineria;

SELECT p.ID_producto,p.nombre,SUM(d.cantidad) unidades
FROM detalle_pedido d
JOIN pedido pe ON pe.ID_pedido=d.ID_pedido
JOIN producto p ON p.ID_producto=d.ID_producto
WHERE pe.estado='Entregado'
GROUP BY p.ID_producto,p.nombre
ORDER BY unidades DESC,p.ID_producto
LIMIT 1;

SELECT c.Desc_Categoria,COUNT(p.ID_producto) productos
FROM Categoria_producto c
LEFT JOIN producto p ON p.Categoria=c.Id_Categoria
GROUP BY c.Id_Categoria,c.Desc_Categoria
ORDER BY productos DESC;

SELECT YEAR(p.fecha_pedido) anio,
       COUNT(DISTINCT p.ID_pedido) pedidos,
       SUM(d.cantidad) unidades,
       SUM(d.cantidad*d.precio_unidad) importe
FROM pedido p
JOIN detalle_pedido d ON d.ID_pedido=p.ID_pedido
WHERE p.estado='Entregado'
GROUP BY YEAR(p.fecha_pedido)
ORDER BY importe DESC;
