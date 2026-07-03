-- =====================================================================
-- TASK 4: Subconsultas y funciones
-- =====================================================================

-- 1. Estudiantes cuya calificación promedio sea mayor al promedio general
--    (AVG() + subconsulta)
SELECT
    e.id_estudiante,
    e.nombre_completo,
    ROUND(AVG(i.calificacion_final), 2) AS promedio_estudiante
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
GROUP BY e.id_estudiante, e.nombre_completo
HAVING AVG(i.calificacion_final) > (
    SELECT AVG(calificacion_final) FROM inscripciones
)
ORDER BY promedio_estudiante DESC;


-- 2. Carreras con estudiantes inscritos en cursos de semestre >= 2
--    Opción A: usando IN
SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE e.id_estudiante IN (
    SELECT i.id_estudiante
    FROM inscripciones i
    JOIN cursos c ON c.id_curso = i.id_curso
    WHERE c.semestre >= 2
);

--    Opción B: usando EXISTS (mismo resultado, otra forma de escribirlo)
SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE EXISTS (
    SELECT 1
    FROM inscripciones i
    JOIN cursos c ON c.id_curso = i.id_curso
    WHERE i.id_estudiante = e.id_estudiante
      AND c.semestre >= 2
);


-- 3. Indicadores generales con ROUND, SUM, MAX, MIN, COUNT

-- 3.1 Cuántos estudiantes hay en total
SELECT COUNT(*) AS total_estudiantes FROM estudiantes;

-- 3.2 Cuántas inscripciones hay en total
SELECT COUNT(*) AS total_inscripciones FROM inscripciones;

-- 3.3 Calificación más alta y más baja registrada
SELECT
    MAX(calificacion_final) AS calificacion_maxima,
    MIN(calificacion_final) AS calificacion_minima
FROM inscripciones;

-- 3.4 Total de créditos que está cursando cada estudiante (SUM)
SELECT
    e.id_estudiante,
    e.nombre_completo,
    SUM(c.creditos) AS total_creditos
FROM estudiantes e
JOIN inscripciones i ON i.id_estudiante = e.id_estudiante
JOIN cursos c ON c.id_curso = i.id_curso
GROUP BY e.id_estudiante, e.nombre_completo
ORDER BY total_creditos DESC;

-- 3.5 Promedio general de calificaciones, redondeado (ROUND + AVG)
SELECT ROUND(AVG(calificacion_final), 2) AS promedio_general
FROM inscripciones;