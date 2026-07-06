-- ============================================================
-- TCL - Transaction Control Language (Lenguaje de Control de Transacciones)
-- ============================================================
-- Se usa para CONTROLAR las transacciones en la base de datos.
-- Una transacción es un grupo de operaciones que se ejecutan
-- como una sola unidad: o todas se completan, o ninguna.
-- Esto garantiza la integridad de los datos.
--
-- Comandos principales:
--   BEGIN       → Inicia una transacción
--   COMMIT      → Confirma y guarda todos los cambios de la transacción
--   ROLLBACK    → Deshace todos los cambios desde el BEGIN (o hasta un SAVEPOINT)
--   SAVEPOINT   → Crea un punto intermedio dentro de la transacción
--                 al que se puede volver con ROLLBACK sin deshacer todo
--
-- Analogía: es como escribir en un borrador (BEGIN), guardar versiones
-- intermedias (SAVEPOINT), y decidir al final si publicas (COMMIT)
-- o borras todo (ROLLBACK).
-- ============================================================


-- ------------------------------------------------------------
-- Ejemplo: actualización de calificaciones con transacción
-- Simula un proceso donde se actualizan notas de forma segura.
-- Si algo falla en el medio, se puede volver atrás.
-- ------------------------------------------------------------

BEGIN;
    -- Actualizamos la calificación del primer estudiante
    UPDATE inscripciones
    SET calificacion_final = 4.8
    WHERE id_inscripcion = 1;

    -- Creamos un punto de guardado intermedio
    -- Si algo falla después de aquí, podemos volver a este punto
    -- sin perder la actualización anterior
    SAVEPOINT sp_primera_actualizacion;

    -- Actualizamos la calificación del segundo estudiante
    UPDATE inscripciones
    SET calificacion_final = 3.5
    WHERE id_inscripcion = 2;

    -- Si detectamos un error en la segunda actualización,
    -- podemos volver al SAVEPOINT sin deshacer la primera:
    -- ROLLBACK TO SAVEPOINT sp_primera_actualizacion;

    -- Si todo está correcto, confirmamos TODOS los cambios
COMMIT;


-- ------------------------------------------------------------
-- Ejemplo con ROLLBACK completo
-- Si algo sale mal antes del COMMIT, deshacemos todo
-- ------------------------------------------------------------

BEGIN;
    UPDATE inscripciones
    SET calificacion_final = 1.0
    WHERE id_inscripcion = 3;

    -- Nos arrepentimos: deshacemos todo lo que hicimos desde el BEGIN
    ROLLBACK;

-- Después del ROLLBACK, la calificación queda como estaba antes
