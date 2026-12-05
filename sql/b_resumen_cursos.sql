-- Pregunta b: matriculados, nota promedio y estudiantes sin nota de cada curso.
-- El LEFT JOIN hace que también aparezcan los cursos sin matriculados.

SELECT
    c.nombre AS curso,
    COUNT(m.id_matricula) AS matriculados,
    ROUND(AVG(m.nota_actual), 2) AS nota_promedio,
    COUNT(m.id_matricula) - COUNT(m.nota_actual) AS sin_nota
FROM cursos c
LEFT JOIN matriculas m ON m.id_curso = c.id_curso
GROUP BY c.id_curso
ORDER BY c.nombre;
