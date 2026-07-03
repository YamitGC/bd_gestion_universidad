-- 1. Diseño inicial y creación de la base de datos:

CREATE DATABASE gestion_academica_universidad;

-- Después de crear la base, conéctate a "gestion_academica_universidad" en pgAdmin antes de crear las tablas

-- -----------------------------------------------------------------
-- Tabla: estudiantes
-- -----------------------------------------------------------------
CREATE TABLE estudiantes (
    id_estudiante       SERIAL PRIMARY KEY,
    nombre_completo      VARCHAR(150) NOT NULL,
    correo_electronico   VARCHAR(150) NOT NULL UNIQUE,
    genero               VARCHAR(20)  NOT NULL CHECK (genero IN ('Masculino', 'Femenino', 'Otro')),
    identificacion       VARCHAR(20)  NOT NULL UNIQUE,
    carrera              VARCHAR(100) NOT NULL,
    fecha_nacimiento     DATE NOT NULL,
    fecha_ingreso        DATE NOT NULL DEFAULT CURRENT_DATE
);

-- -----------------------------------------------------------------
-- Tabla: docentes
-- -----------------------------------------------------------------
CREATE TABLE docentes (
    id_docente             SERIAL PRIMARY KEY,
    nombre_completo         VARCHAR(150) NOT NULL,
    correo_institucional    VARCHAR(150) NOT NULL UNIQUE,
    departamento_academico  VARCHAR(100) NOT NULL,
    anios_experiencia       INTEGER NOT NULL CHECK (anios_experiencia >= 0)
);

-- -----------------------------------------------------------------
-- Tabla: cursos
-- -----------------------------------------------------------------
CREATE TABLE cursos (
    id_curso    SERIAL PRIMARY KEY,
    nombre      VARCHAR(150) NOT NULL,
    codigo      VARCHAR(20)  NOT NULL UNIQUE,
    creditos    INTEGER NOT NULL CHECK (creditos > 0),
    semestre    INTEGER NOT NULL CHECK (semestre BETWEEN 1 AND 10),
    id_docente  INTEGER,
    CONSTRAINT fk_cursos_docente
        FOREIGN KEY (id_docente)
        REFERENCES docentes (id_docente)
        ON DELETE SET NULL
);

-- -----------------------------------------------------------------
-- Tabla: inscripciones
-- -----------------------------------------------------------------
CREATE TABLE inscripciones (
    id_inscripcion       SERIAL PRIMARY KEY,
    id_estudiante         INTEGER NOT NULL,
    id_curso               INTEGER NOT NULL,
    fecha_inscripcion     DATE NOT NULL DEFAULT CURRENT_DATE,
    calificacion_final     NUMERIC(3,1) CHECK (calificacion_final BETWEEN 0.0 AND 5.0),
    CONSTRAINT fk_inscripciones_estudiante
        FOREIGN KEY (id_estudiante)
        REFERENCES estudiantes (id_estudiante)
        ON DELETE CASCADE,
    CONSTRAINT fk_inscripciones_curso
        FOREIGN KEY (id_curso)
        REFERENCES cursos (id_curso)
        ON DELETE CASCADE,
    CONSTRAINT uq_estudiante_curso UNIQUE (id_estudiante, id_curso)
);