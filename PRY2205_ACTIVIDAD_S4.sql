SELECT table_name FROM user_tables;
DESC TRABAJADOR;
DESC COMUNA_CIUDAD;

//CASO 1
SELECT 
    t.numrut || '-' || t.dvrut AS rut,
    t.nombre || ' ' || t.appaterno || ' ' || t.apmaterno AS nombre_completo,
    t.sueldo_base,
    c.nombre_ciudad
FROM trabajador t
JOIN comuna_ciudad c 
    ON t.id_ciudad = c.id_ciudad
WHERE t.sueldo_base BETWEEN 650000 AND 3000000
ORDER BY c.nombre_ciudad DESC, t.sueldo_base ASC;

//CASO 2
SELECT 
    t.numrut || '-' || t.dvrut AS rut,
    t.nombre || ' ' || t.appaterno || ' ' || t.apmaterno AS nombre_completo,
    COUNT(tc.nro_ticket) AS cantidad_tickets,
    SUM(tc.monto_ticket) AS total_vendido,
    SUM(ct.valor_comision) AS total_comision,
    c.nombre_ciudad
FROM trabajador t
JOIN tipo_trabajador tt 
    ON t.id_categoria_t = tt.id_categoria
JOIN tickets_concierto tc 
    ON t.numrut = tc.numrut_t
JOIN comisiones_ticket ct 
    ON tc.nro_ticket = ct.nro_ticket
JOIN comuna_ciudad c 
    ON t.id_ciudad = c.id_ciudad
WHERE tt.desc_categoria = 'CAJERO'
GROUP BY 
    t.numrut, t.dvrut, t.nombre, t.appaterno, t.apmaterno, c.nombre_ciudad
HAVING SUM(tc.monto_ticket) > 50000
ORDER BY total_vendido DESC;

//CASO 3
SELECT 
    t.numrut || '-' || t.dvrut AS rut,
    t.nombre || ' ' || t.appaterno || ' ' || t.apmaterno AS nombre_completo,

    TRUNC(MONTHS_BETWEEN(SYSDATE, t.fecing) / 12) AS anios_trabajados,

    CASE 
        WHEN TRUNC(MONTHS_BETWEEN(SYSDATE, t.fecing) / 12) <= 10 
        THEN ROUND(t.sueldo_base * 0.10)
        ELSE ROUND(t.sueldo_base * 0.15)
    END AS bono_antiguedad,

    CASE 
        WHEN i.nombre_isapre = 'FONASA'
        THEN ROUND(t.sueldo_base * 0.01)
        ELSE 0
    END AS bono_extra

FROM trabajador t
JOIN isapre i 
    ON t.cod_isapre = i.cod_isapre

ORDER BY t.numrut ASC;