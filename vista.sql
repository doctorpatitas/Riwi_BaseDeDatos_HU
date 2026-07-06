-- ============================================================
-- VISTA - vista_historial_academico
-- ============================================================
-- Una vista es una consulta guardada con nombre.
-- No almacena datos, solo guarda la consulta SQL.
-- Cada vez que la consultas, ejecuta el SELECT internamente.
-- Sirve para simplificar consultas complejas y controlar
-- qué datos puede ver cada usuario.
--
-- Comandos:
--   CREATE VIEW  → Crea la vista
--   SELECT       → Consulta la vista como si fuera una tabla
--   DROP VIEW    → Elimina la vista
-- ============================================================


-- ------------------------------------------------------------
-- CREATE VIEW
-- Crea la vista con el historial académico completo
-- Muestra: nombre del estudiante, nombre del curso,
--          nombre del docente, semestre y calificación final
-- ------------------------------------------------------------
CREATE VIEW vista_historial_academico AS
SELECT
    estudiantes.nombre_completo  AS estudiante,
    cursos.nombre                AS curso,
    docentes.nombre_completo     AS docente,
    cursos.semestre,
    inscripciones.calificacion_final
FROM inscripciones
JOIN estudiantes ON inscripciones.id_estudiante = estudiantes.id_estudiante
JOIN cursos      ON inscripciones.id_curso      = cursos.id_curso
JOIN docentes    ON cursos.id_docente           = docentes.id_docente;


-- ------------------------------------------------------------
-- Consultar la vista
-- Se usa igual que una tabla normal con SELECT
-- ------------------------------------------------------------
SELECT * FROM vista_historial_academico;


-- ------------------------------------------------------------
-- DROP VIEW
-- Elimina la vista (no elimina los datos originales)
-- ------------------------------------------------------------
-- DROP VIEW vista_historial_academico;
