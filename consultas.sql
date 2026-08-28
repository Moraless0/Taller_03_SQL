USE veterinaria_m;

DROP TABLE IF EXISTS resumen_mascotas;
CREATE TABLE resumen_mascotas AS
SELECT
    m.id_mascota,
    m.nombre,
    m.especie,
    d.nombre_completo AS dueño
FROM mascota m
JOIN dueno d ON m.cedula_dueno = d.cedula;

SELECT * FROM resumen_mascotas;

SELECT
    m.nombre AS nombre_mascota,
    m.especie AS tipo,
    m.raza
FROM mascota m;

SELECT
    d.nombre_completo,
    (SELECT COUNT(*) FROM mascota m WHERE m.cedula_dueno = d.cedula) AS cantidad_mascotas
FROM dueno d
WHERE (SELECT COUNT(*) FROM mascota m WHERE m.cedula_dueno = d.cedula) > 1;

SELECT
    id_mascota,
    COUNT(*) AS total_visitas
FROM visita
GROUP BY id_mascota;

SELECT COUNT(*) AS total_mascotas FROM mascota;

SELECT AVG(precio_base) AS precio_promedio FROM servicio;

SELECT MAX(edad) AS edad_maxima FROM mascota;

SELECT
    cedula,
    CONCAT(nombre_completo, ' - ', telefono) AS contacto
FROM dueno;

SELECT
    UPPER(nombre) AS servicio_mayuscula,
    LOWER(descripcion) AS descripcion_minuscula
FROM servicio;

SELECT
    nombre,
    LENGTH(nombre) AS longitud_nombre,
    SUBSTRING(cedula, 1, 4) AS cedula_inicio,
    TRIM(direccion) AS direccion_limpia
FROM dueno;

SELECT ROUND(AVG(precio_base), 2) AS precio_promedio_redondeado FROM servicio;

SELECT
    nombre,
    IF(vacunada = 1, 'Vacunada', 'No vacunada') AS estado_vacunacion
FROM mascota;

SELECT
    v.id_visita,
    m.nombre AS mascota,
    s.nombre AS servicio,
    v.fecha
FROM visita v
JOIN mascota m ON v.id_mascota = m.id_mascota
JOIN servicio s ON v.id_servicio = s.id_servicio;


SELECT
    m.nombre AS mascota,
    v.fecha,
    s.nombre AS servicio
FROM visita v
JOIN mascota m ON v.id_mascota = m.id_mascota
JOIN servicio s ON v.id_servicio = s.id_servicio
ORDER BY v.fecha DESC;


SELECT
    especie,
    COUNT(*) AS cantidad
FROM mascota
GROUP BY especie;


SELECT
    t.nombre AS tratamiento,
    m.nombre AS mascota,
    m.especie
FROM tratamiento t
JOIN visita v ON t.id_visita = v.id_visita
JOIN mascota m ON v.id_mascota = m.id_mascota
WHERE m.especie = 'perro';


SELECT
    d.nombre_completo AS dueño,
    COUNT(v.id_visita) AS total_visitas,
    SUM(s.precio_base) AS total_gastado
FROM dueno d
JOIN mascota m ON d.cedula = m.cedula_dueno
JOIN visita v ON m.id_mascota = v.id_mascota
JOIN servicio s ON v.id_servicio = s.id_servicio
GROUP BY d.cedula, d.nombre_completo;
