-- =====================================================================
-- TASK 5: Creación de una vista
-- =====================================================================

-- La vista debe mostrar: nombre del estudiante, nombre del curso,
-- nombre del docente, semestre y calificación final.
-- Para eso necesitamos unir 4 tablas: estudiantes, inscripciones,
-- cursos y docentes.

CREATE VIEW vista_historial_academico AS
SELECT
    e.nombre_completo   AS nombre_estudiante,
    c.nombre             AS nombre_curso,
    d.nombre_completo    AS nombre_docente,
    c.semestre,
    i.calificacion_final
FROM inscripciones i
JOIN estudiantes e ON e.id_estudiante = i.id_estudiante
JOIN cursos c        ON c.id_curso = i.id_curso
LEFT JOIN docentes d  ON d.id_docente = c.id_docente;

-- Verificación: consultarla como si fuera una tabla normal
SELECT * FROM vista_historial_academico;