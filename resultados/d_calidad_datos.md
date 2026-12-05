# Pregunta d: calidad de los datos

Las consultas están en [`sql/d_calidad_datos.sql`](../sql/d_calidad_datos.sql).

## 1. Estudiantes repetidos

| Correo | Registros |
|---|---|
| miguel.cardona97@utp.edu.co | 5 y 59 |
| daniela.lopez52@utp.edu.co | 18 y 60 |

Los estudiantes con id 5 y 59 son la misma persona, y lo mismo pasa con el 18 y el 60. Los encontré agrupando los correos después de quitarles los espacios con `TRIM` y pasarlos a minúsculas con `LOWER`. Cada pareja tiene el mismo nombre y la misma ciudad, y en los registros 59 y 60 el correo está escrito con mayúsculas (en el 59 también tiene espacios de más).

Lo correcto sería dejar un solo registro por estudiante, conservar el 5 y el 18 porque tienen el correo bien escrito, y pasar a ellos las matrículas del 59 y el 60. Esto no cambia los resultados por curso, ya que los registros repetidos no comparten ningún curso.

## 2. Matrículas con nota pero sin ingreso

Hay 14 matrículas que tienen nota aunque el estudiante nunca ha ingresado al curso. Por ejemplo, la matrícula 111 tiene 5.0 en Bases de Datos I sin ningún acceso registrado. La lista completa sale al ejecutar la segunda consulta de sql/d_calidad_datos.sql.

Las encontré buscando las matrículas con `ultimo_acceso` vacío y `nota_actual` con valor.

En este caso no basta con borrar la nota, porque puede ser una evaluación que se hizo fuera de Moodle o un acceso que la plataforma no registró. Lo correcto sería confirmarlo con el docente de cada curso antes de cambiar algo.

## 3. Otras revisiones

También revisé las notas y las fechas, y no encontré problemas. Ninguna nota está por fuera de 0 a 5, ningún acceso es anterior a la fecha de matrícula y ninguno es posterior a la fecha de corte (2026-11-15). Lo comprobé con una consulta que busca los valores por fuera de esos límites, y no devolvió filas.