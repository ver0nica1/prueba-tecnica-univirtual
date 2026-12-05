-- Pregunta c: los 3 cursos con mayor porcentaje de estudiantes en riesgo. Un estudiante está en riesgo si su nota es menor a 3.0, 
-- si nunca ha ingresado o si lleva más de 14 días sin ingresar (hasta la fecha de corte, 2026-11-15).

WITH estado AS (
    SELECT
        id_curso,
        CASE
            WHEN nota_actual < 3.0 THEN 1
            WHEN ultimo_acceso IS NULL THEN 1
            WHEN julianday('2026-11-15') - julianday(ultimo_acceso) > 14 THEN 1
            ELSE 0
        END AS en_riesgo
    FROM matriculas
)
SELECT
    c.nombre AS curso,
    COUNT(*) AS matriculados,
    SUM(e.en_riesgo) AS en_riesgo,
    ROUND(100.0 * SUM(e.en_riesgo) / COUNT(*), 1) AS porcentaje_riesgo
FROM estado e
JOIN cursos c ON c.id_curso = e.id_curso
GROUP BY c.id_curso
ORDER BY porcentaje_riesgo DESC
LIMIT 3;
