-- 1. Verificamos cuántos registros hay antes del filtro
SELECT COUNT(*) AS filas_antes FROM Movimientos;

-- 2. Eliminamos los registros que NO pertenecen al Top 20 de aeropuertos por pasajeros
WITH        Top20Aeropuertos AS (    
    SELECT TOP 20   ae.id_aeropuerto,
                    SUM(pax) AS pax_total
    FROM            Aeropuertos ae
    JOIN            Movimientos mov ON  mov.id_aeropuerto_local = ae.id_aeropuerto
                                    OR  mov.id_aeropuerto_remoto = ae.id_aeropuerto
    GROUP BY        ae.id_aeropuerto, ae.codigo
    ORDER BY        pax_total DESC
)
DELETE FROM Movimientos
WHERE       id_aeropuerto_local NOT IN (SELECT id_aeropuerto FROM Top20Aeropuertos)
        OR  id_aeropuerto_remoto NOT IN (SELECT id_aeropuerto FROM Top20Aeropuertos);

-- 3. Verificamos cuántos registros quedaron después del filtro
SELECT COUNT(*) AS Filas_despues FROM Movimientos;