-- Pregunta d: revisión de la calidad de los datos.

-- 1. Estudiantes repetidos: tienen el mismo correo si se ignoran mayúsculas y espacios.
SELECT
    LOWER(TRIM(correo)) AS correo_limpio,
    COUNT(*) AS registros,
    GROUP_CONCAT(id_estudiante, ', ') AS ids
FROM estudiantes
GROUP BY correo_limpio
HAVING COUNT(*) > 1;

-- 2. Matrículas con nota aunque el estudiante nunca ha ingresado al curso.
SELECT
    m.id_matricula,
    e.nombres || ' ' || e.apellidos AS nombre,
    c.nombre AS curso,
    m.nota_actual
FROM matriculas m
JOIN estudiantes e ON e.id_estudiante = m.id_estudiante
JOIN cursos c ON c.id_curso = m.id_curso
WHERE m.ultimo_acceso IS NULL
  AND m.nota_actual IS NOT NULL
ORDER BY c.nombre;

-- 3. Notas fuera de 0 a 5 o fechas imposibles (no encontró ninguna).
SELECT *
FROM matriculas
WHERE nota_actual < 0
   OR nota_actual > 5
   OR ultimo_acceso < fecha_matricula
   OR ultimo_acceso > '2026-11-15';
