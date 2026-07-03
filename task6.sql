-- =====================================================================
-- TASK 6: Control de acceso y transacciones
-- =====================================================================

-- -----------------------------------------------------------------
-- 1. Crear el rol y otorgar permiso de solo lectura sobre la vista
-- -----------------------------------------------------------------

-- Creamos el rol (LOGIN le permite conectarse; si solo quieres un rol
-- "de agrupación" sin conexión propia, puedes omitir LOGIN).
CREATE ROLE revisor_academico WITH LOGIN PASSWORD 'clave_segura_123';

-- Le damos permiso de SOLO LECTURA sobre la vista (no sobre las tablas base)
GRANT SELECT ON vista_historial_academico TO revisor_academico;


-- -----------------------------------------------------------------
-- 2. Revocar permisos de modificación sobre inscripciones
-- -----------------------------------------------------------------

-- Por seguridad, revocamos explícitamente cualquier permiso de escritura
-- que el rol pudiera tener sobre la tabla base inscripciones.
REVOKE INSERT, UPDATE, DELETE ON inscripciones FROM revisor_academico;

-- Verificación: qué privilegios tiene el rol actualmente
SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee = 'revisor_academico';


-- -----------------------------------------------------------------
-- 3. Simular actualización de calificaciones con transacciones
-- -----------------------------------------------------------------

-- Vemos el estado actual de una inscripción antes de tocar nada
SELECT id_inscripcion, id_estudiante, id_curso, calificacion_final
FROM inscripciones
WHERE id_inscripcion = 1;

BEGIN;

-- Primer cambio: actualizamos la calificación de la inscripción 1
UPDATE inscripciones
SET calificacion_final = 5.0
WHERE id_inscripcion = 1;

-- Guardamos un punto de retorno después de este primer cambio
SAVEPOINT antes_segundo_cambio;

-- Segundo cambio: actualizamos otra calificación (inscripción 2)
UPDATE inscripciones
SET calificacion_final = 0.5
WHERE id_inscripcion = 2;

-- Nos arrepentimos SOLO del segundo cambio: volvemos al savepoint
ROLLBACK TO antes_segundo_cambio;

-- Confirmamos la transacción: el primer cambio (inscripción 1) queda
-- guardado permanentemente; el segundo (inscripción 2) nunca se aplicó.
COMMIT;

-- Verificación final
SELECT id_inscripcion, id_estudiante, id_curso, calificacion_final
FROM inscripciones
WHERE id_inscripcion IN (1, 2);