USE jardineria;
GO
-- Esperado: 318 / 8540 / 217738.00; entregados: 174 / 4689 / 148259.00.
SELECT COUNT(*) filas,SUM(cantidad) unidades,SUM(importe_linea) importe FROM dm.FactVentas;
SELECT COUNT(*) filas,SUM(cantidad) unidades,SUM(importe_linea) importe FROM dm.vwVentasEntregadas;
-- Debe devolver cero filas si no hay huérfanos.
SELECT f.venta_key FROM dm.FactVentas f
LEFT JOIN dm.DimTiempo t ON t.tiempo_key=f.tiempo_key
LEFT JOIN dm.DimProducto p ON p.producto_key=f.producto_key
LEFT JOIN dm.DimCliente c ON c.cliente_key=f.cliente_key
LEFT JOIN dm.DimVendedor v ON v.vendedor_key=f.vendedor_key
LEFT JOIN dm.DimEstado e ON e.estado_key=f.estado_key
WHERE t.tiempo_key IS NULL OR p.producto_key IS NULL OR c.cliente_key IS NULL
   OR v.vendedor_key IS NULL OR e.estado_key IS NULL;
-- No crear UNIQUE(ID_pedido,numero_linea): la fuente repite esa combinación.
SELECT ID_pedido,numero_linea,COUNT(*) repeticiones FROM dbo.detalle_pedido
GROUP BY ID_pedido,numero_linea HAVING COUNT(*)>1;
-- 13 cabeceras sin detalle; 6 tienen estado Entregado.
SELECT p.ID_pedido,p.estado FROM dbo.pedido p
LEFT JOIN dbo.detalle_pedido d ON d.ID_pedido=p.ID_pedido
WHERE d.ID_detalle_pedido IS NULL;
-- Fechas anómalas, que no se cambian ni se usan para atribuir el año de venta.
SELECT ID_pedido,fecha_pedido,fecha_entrega,estado FROM dbo.pedido
WHERE fecha_entrega<fecha_pedido OR (estado=N'Entregado' AND fecha_entrega IS NULL);
-- Categorías sin productos (Herbaceas tiene cero): control sobre la fuente.
SELECT c.Id_Categoria,c.Desc_Categoria,COUNT(p.ID_producto) productos
FROM dbo.Categoria_producto c LEFT JOIN dbo.producto p ON p.Categoria=c.Id_Categoria
GROUP BY c.Id_Categoria,c.Desc_Categoria ORDER BY productos DESC;
