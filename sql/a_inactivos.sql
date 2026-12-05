-- Pregunta a: estudiantes que llevan más de 14 días sin ingresar a un curso o que nunca han ingresado.
-- Los días se cuentan hasta la fecha de corte de los datos (2026-11-15).
-- Si nunca ha ingresado, ultimo_acceso dice 'Nunca ha ingresado' y los días quedan vacíos.

SELECT
    e.nombres || ' ' || e.apellidos AS nombre,
    LOWER(TRIM(e.correo)) AS correo,
    c.nombre AS curso,
    COALESCE(m.ultimo_acceso, 'Nunca ha ingresado') AS ultimo_acceso,
    CAST(julianday('2026-11-15') - julianday(m.ultimo_acceso) AS INTEGER) AS dias_sin_ingresar
FROM matriculas m
JOIN estudiantes e ON e.id_estudiante = m.id_estudiante
JOIN cursos c ON c.id_curso = m.id_curso
WHERE m.ultimo_acceso IS NULL
   OR julianday('2026-11-15') - julianday(m.ultimo_acceso) > 14
ORDER BY c.nombre, m.ultimo_acceso;
