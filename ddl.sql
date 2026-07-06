-- ============================================================
-- DDL - Data Definition Language (Lenguaje de Definición de Datos)
-- ============================================================
-- Se usa para DEFINIR y MODIFICAR la estructura de la base de datos.
-- No manipula datos, solo define cómo se almacenan.
--
-- Comandos principales:
--   CREATE  → Crea bases de datos, tablas, índices, vistas
--   ALTER   → Modifica una tabla existente (agrega/elimina columnas)
--   DROP    → Elimina una tabla o base de datos completa
-- ============================================================


-- ------------------------------------------------------------
-- CREATE DATABASE
-- Crea la base de datos del sistema académico
-- ------------------------------------------------------------
CREATE DATABASE gestion_academica_universidad;


-- ------------------------------------------------------------
-- CREATE TABLE
-- Define la estructura de cada tabla con sus columnas,
-- tipos de datos y restricciones (constraints)
--
-- Restricciones usadas:
--   PRIMARY KEY   → Identifica de forma única cada fila
--   SERIAL        → Entero autoincremental (equivale a AUTO_INCREMENT en MySQL)
--   NOT NULL      → El campo no puede quedar vacío
--   UNIQUE        → No se pueden repetir valores en esa columna
--   REFERENCES    → Define una llave foránea (FK) que apunta a otra tabla
--   CHECK         → Valida que el valor cumpla una condición lógica
-- ------------------------------------------------------------

-- Tabla: estudiantes
CREATE TABLE estudiantes (
    id_estudiante     SERIAL PRIMARY KEY,
    nombre_completo   VARCHAR(125) NOT NULL,
    correo_electronico VARCHAR(200) UNIQUE NOT NULL,
    genero            VARCHAR(125),
    identificacion    INT UNIQUE NOT NULL,
    carrera           VARCHAR(125) NOT NULL,
    fecha_nacimiento  DATE NOT NULL,
    fecha_ingreso     DATE NOT NULL
);

-- Tabla: docentes
CREATE TABLE docentes (
    id_docente            SERIAL PRIMARY KEY,
    nombre_completo       VARCHAR(125) NOT NULL,
    correo_institucional  VARCHAR(200) UNIQUE NOT NULL,
    departamento_academico VARCHAR(125) NOT NULL,
    anios_experiencia     INT NOT NULL
);

-- Tabla: cursos
-- CHECK asegura que los créditos sean positivos y el semestre esté entre 1 y 10
CREATE TABLE cursos (
    id_curso   SERIAL PRIMARY KEY,
    nombre     VARCHAR(125) NOT NULL,
    codigo     INT UNIQUE NOT NULL,
    creditos   INT NOT NULL CHECK (creditos > 0),
    semestre   INT NOT NULL CHECK (semestre >= 1 AND semestre <= 10),
    id_docente INT REFERENCES docentes(id_docente) ON DELETE SET NULL
);

-- Tabla: inscripciones
-- Relaciona estudiantes con cursos
-- calificacion_final puede ser NULL porque al inscribirse aún no hay nota
CREATE TABLE inscripciones (
    id_inscripcion    SERIAL PRIMARY KEY,
    id_estudiante     INT REFERENCES estudiantes(id_estudiante),
    id_curso          INT REFERENCES cursos(id_curso),
    fecha_inscripcion DATE NOT NULL,
    calificacion_final NUMERIC(4,2)
);


-- ------------------------------------------------------------
-- ALTER TABLE
-- Modifica una tabla que ya existe.
-- Se usa para agregar, modificar o eliminar columnas.
-- ------------------------------------------------------------

-- Agregar una nueva columna a estudiantes
ALTER TABLE estudiantes
ADD COLUMN estado_academico VARCHAR(125);

-- Si quisiéramos eliminar esa columna (DROP COLUMN):
-- ALTER TABLE estudiantes DROP COLUMN estado_academico;


-- ------------------------------------------------------------
-- DROP TABLE
-- Elimina una tabla completa con todos sus datos.
-- ¡Usar con cuidado! Esta operación no se puede deshacer.
-- ------------------------------------------------------------

-- Ejemplo (no ejecutar en producción):
-- DROP TABLE inscripciones;
-- DROP TABLE cursos;
-- DROP TABLE docentes;
-- DROP TABLE estudiantes;
