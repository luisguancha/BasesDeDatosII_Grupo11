-- EA3 - Consultas del Data Mart. Ventas = pedidos Entregados.
SET NAMES utf8mb4;
USE datamart_jardineria_ea3;
-- Los primeros puestos empatados se conservan.
WITH unidades_producto AS (
 SELECT p.id_producto_origen,p.nombre_producto,SUM(f.cantidad) unidades,
        DENSE_RANK() OVER (ORDER BY SUM(f.cantidad) DESC) puesto
 FROM vwVentasEntregadas f JOIN DimProducto p ON p.producto_key=f.producto_key
 GROUP BY p.id_producto_origen,p.nombre_producto)
SELECT id_producto_origen,nombre_producto,unidades FROM unidades_producto WHERE puesto=1;
-- Contar el catálogo completo, incluso categorías sin productos y sin ventas.
SELECT c.Desc_Categoria categoria,COUNT(p.producto_key) productos
FROM staging_jardineria_ea3.stg_categoria_producto c
LEFT JOIN DimProducto p ON p.id_categoria_origen=c.Id_Categoria
GROUP BY c.Id_Categoria,c.Desc_Categoria ORDER BY productos DESC,categoria;
-- El año corresponde a fecha_pedido; importe, unidades y pedidos son medidas distintas.
SELECT t.anio,COUNT(DISTINCT f.id_pedido) pedidos_con_detalle,COUNT(*) detalles,
       SUM(f.cantidad) unidades,SUM(f.importe_linea) importe
FROM vwVentasEntregadas f JOIN DimTiempo t ON t.tiempo_key=f.tiempo_key
GROUP BY t.anio ORDER BY t.anio;
