-- ============================================================
-- DCL - Data Control Language (Lenguaje de Control de Datos)
-- ============================================================
-- Se usa para CONTROLAR el acceso y los permisos sobre
-- los objetos de la base de datos.
--
-- Comandos principales:
--   GRANT   → Otorga permisos a un usuario o rol
--   REVOKE  → Quita permisos a un usuario o rol
--
-- Tipos de permisos comunes:
--   SELECT  → Permiso de solo lectura
--   INSERT  → Permiso para insertar datos
--   UPDATE  → Permiso para modificar datos
--   DELETE  → Permiso para eliminar datos
--   ALL     → Todos los permisos anteriores
-- ============================================================


-- ------------------------------------------------------------
-- GRANT
-- Otorga permisos a un rol o usuario sobre un objeto.
--
-- Estructura:
--   GRANT tipo_permiso ON objeto TO rol_o_usuario;
-- ------------------------------------------------------------

-- Primero creamos el rol revisor_academico
CREATE ROLE revisor_academico;

-- Otorgamos solo lectura (SELECT) sobre la vista del historial académico
-- El rol puede consultar pero NO modificar datos
GRANT SELECT ON vista_historial_academico TO revisor_academico;


-- ------------------------------------------------------------
-- REVOKE
-- Quita permisos que fueron otorgados anteriormente con GRANT.
--
-- Estructura:
--   REVOKE tipo_permiso ON objeto FROM rol_o_usuario;
-- ------------------------------------------------------------

-- Revocar permisos de modificación en inscripciones para el rol
-- (quita INSERT, UPDATE y DELETE, dejando solo SELECT si lo tenía)
REVOKE INSERT, UPDATE, DELETE ON inscripciones FROM revisor_academico;
