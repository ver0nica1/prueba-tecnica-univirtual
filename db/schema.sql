-- Crea las tablas de la prueba técnica.
-- Se borran primero para poder ejecutar la carga varias veces desde cero.

DROP TABLE IF EXISTS matriculas;
DROP TABLE IF EXISTS estudiantes;
DROP TABLE IF EXISTS cursos;

CREATE TABLE cursos (
    id_curso   INTEGER PRIMARY KEY,
    codigo     TEXT NOT NULL,
    nombre     TEXT NOT NULL,
    programa   TEXT NOT NULL,   -- Pregrado, Posgrado o Continua
    docente    TEXT
);

CREATE TABLE estudiantes (
    id_estudiante  INTEGER PRIMARY KEY,
    nombres        TEXT NOT NULL,
    apellidos      TEXT NOT NULL,
    correo         TEXT NOT NULL,   -- sin UNIQUE: hay correos repetidos que se revisan en la pregunta d
    ciudad         TEXT
);

CREATE TABLE matriculas (
    id_matricula     INTEGER PRIMARY KEY,
    id_estudiante    INTEGER NOT NULL REFERENCES estudiantes(id_estudiante),
    id_curso         INTEGER NOT NULL REFERENCES cursos(id_curso),
    fecha_matricula  TEXT NOT NULL,  -- formato AAAA-MM-DD
    ultimo_acceso    TEXT,           -- NULL = nunca ha ingresado
    nota_actual      REAL            -- NULL = sin nota
);