-- =====================================================================
-- TASK 3: Consultas básicas y manipulación
-- =====================================================================

-- 1. Listar todos los estudiantes con sus inscripciones y cursos (JOIN)
SELECT
    e.id_estudiante,
    e.nombre_completo   AS estudiante,
    c.nombre            AS curso,
    i.fecha_inscripcion,
    i.calificacion_final
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
JOIN cursos c ON c.id_curso = i.id_curso
ORDER BY e.id_estudiante;


-- 2. Cursos dictados por docentes con más de 5 años de experiencia
SELECT
    c.nombre AS curso,
    c.codigo,
    d.nombre_completo AS docente,
    d.anios_experiencia
FROM cursos c
JOIN docentes d ON d.id_docente = c.id_docente
WHERE d.anios_experiencia > 5;


-- 3. Promedio de calificaciones por curso (GROUP BY + AVG)
SELECT
    c.id_curso,
    c.nombre AS curso,
    ROUND(AVG(i.calificacion_final), 2) AS promedio_calificacion
FROM cursos c
JOIN inscripciones i ON i.id_curso = c.id_curso
GROUP BY c.id_curso, c.nombre
ORDER BY promedio_calificacion DESC;


-- 4. Estudiantes inscritos en más de un curso (HAVING COUNT(*) > 1)
SELECT
    e.id_estudiante,
    e.nombre_completo,
    COUNT(*) AS cantidad_cursos
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
GROUP BY e.id_estudiante, e.nombre_completo
HAVING COUNT(*) > 1
ORDER BY cantidad_cursos DESC;


-- 5. ALTER TABLE: agregar columna estado_academico a estudiantes
ALTER TABLE estudiantes
    ADD COLUMN estado_academico VARCHAR(20) NOT NULL DEFAULT 'Activo';

-- Verificación:
SELECT id_estudiante, nombre_completo, estado_academico FROM estudiantes;


-- 6. Eliminar un docente y observar el efecto en cursos
-- (id_docente en cursos tiene ON DELETE SET NULL)

-- Antes de eliminar, vemos qué cursos tiene el docente:
SELECT id_curso, nombre, id_docente
FROM cursos
WHERE id_docente = 3;

-- Eliminamos el docente:
DELETE FROM docentes WHERE id_docente = 3;

-- Verificamos el efecto: el curso NO se borra, solo queda con id_docente = NULL
SELECT id_curso, nombre, id_docente
FROM cursos
WHERE id_docente IS NULL;


-- 7. Cursos con más de 2 estudiantes inscritos (GROUP BY + COUNT + HAVING)
SELECT
    c.id_curso,
    c.nombre AS curso,
    COUNT(i.id_estudiante) AS total_estudiantes
FROM cursos c
JOIN inscripciones i ON i.id_curso = c.id_curso
GROUP BY c.id_curso, c.nombre
HAVING COUNT(i.id_estudiante) > 2
ORDER BY total_estudiantes DESC;