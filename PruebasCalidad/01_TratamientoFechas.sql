-- EA4 Grupo 11. MySQL 8.4. Ejecutar después de la cadena EA3.
-- Conservo las fechas de origen y separo las que requieren revisión.
-- Para las pruebas aisladas, el ejecutor cambia los nombres de estas bases.
SET NAMES utf8mb4;
CREATE OR REPLACE VIEW datamart_jardineria_ea3.vwCalidadFechasPedido AS
SELECT ID_pedido AS id_pedido, fecha_pedido,
       fecha_entrega AS fecha_entrega_original,
       CASE WHEN fecha_entrega >= fecha_pedido THEN fecha_entrega END AS fecha_entrega_validada,
       CASE
         WHEN fecha_entrega IS NULL AND UPPER(TRIM(estado))='ENTREGADO' THEN 'ENTREGADO_SIN_FECHA'
         WHEN fecha_entrega < fecha_pedido THEN 'ENTREGA_ANTERIOR_AL_PEDIDO'
         ELSE 'SIN_INCIDENCIA'
       END AS incidencia,
       CASE WHEN fecha_entrega >= fecha_pedido THEN DATEDIFF(fecha_entrega,fecha_pedido) END AS dias_entrega_validos
FROM staging_jardineria_ea3.stg_pedido;
