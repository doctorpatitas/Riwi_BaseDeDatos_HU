-- ============================================================
-- DML - Data Manipulation Language (Lenguaje de Manipulación de Datos)
-- ============================================================
-- Se usa para INSERTAR, MODIFICAR y ELIMINAR datos dentro
-- de las tablas que ya existen.
--
-- Comandos principales:
--   INSERT  → Agrega nuevas filas a una tabla
--   UPDATE  → Modifica datos existentes
--   DELETE  → Elimina filas de una tabla
-- ============================================================


-- ------------------------------------------------------------
-- INSERT INTO
-- Inserta una o varias filas en una tabla.
-- El id (SERIAL) no se incluye porque se genera automáticamente.
-- Los valores de texto van entre comillas simples ('').
-- Las fechas van en formato 'YYYY-MM-DD'.
-- ------------------------------------------------------------

-- Insertar estudiantes (mínimo 5)
INSERT INTO estudiantes (nombre_completo, correo_electronico, genero, identificacion, carrera, fecha_nacimiento, fecha_ingreso)
VALUES
    ('Carlos Perez',      'carlitos123@gmail.com',  'masculino', 13423412, 'Bioquimica',   '2001-03-12', '2026-02-11'),
    ('Andres Gonzalez',   'andres@gmail.com',        'masculino', 513423,   'Matematicas',  '2005-04-11', '2026-05-21'),
    ('Sebastian Tapia',   'aba@gmail.com',            'masculino', 128341,   'Ingles',       '2007-12-11', '2026-01-15'),
    ('Federico Gonzalez', 'fd@gmail.com',             'masculino', 521663,   'Español',      '2006-02-21', '2026-03-10'),
    ('Belen Zambrano',    'dragonxdmui@gmail.com',   'femenino',  6626643,  'Fisica',       '2007-06-12', '2026-04-05');

-- Insertar docentes (mínimo 3)
INSERT INTO docentes (nombre_completo, correo_institucional, departamento_academico, anios_experiencia)
VALUES
    ('Domenico Vidal',   'venomgpoinside@losrolex', 'Ingenieria y Tecnologia', 5),
    ('Martin Gonzalez',  'kirikura@losrolex',        'Humanidades',             17),
    ('Richard Vizcaino', 'ybafaceger@losrolex',      'Ciencias de la Salud',    20);

-- Insertar cursos (mínimo 4)
-- id_docente referencia la tabla docentes (1=Domenico, 2=Martin, 3=Richard)
INSERT INTO cursos (nombre, codigo, creditos, semestre, id_docente)
VALUES
    ('Calculo Diferencial', 1001, 4,  1, 1),
    ('Etica',               1002, 12, 2, 2),
    ('Medicina',            1003, 25, 5, 3),
    ('Fisica',              1004, 15, 3, 1);

-- Insertar inscripciones (mínimo 8)
-- calificacion_final puede ser NULL si el estudiante aún no tiene nota
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion, calificacion_final)
VALUES
    (3, 1, '2026-01-15', 4.5),
    (4, 2, '2026-01-17', 5.0),
    (5, 1, '2026-01-21', 3.0),
    (6, 4, '2026-01-29', 8.0),
    (7, 3, '2026-02-10', 7.0),
    (5, 3, '2026-02-11', 5.5),
    (3, 2, '2026-02-15', 8.3),
    (4, 4, '2026-02-20', 9.0);


-- ------------------------------------------------------------
-- UPDATE
-- Modifica datos existentes en una tabla.
-- IMPORTANTE: siempre usar WHERE para no actualizar todas las filas.
-- ------------------------------------------------------------

-- Actualizar la calificación de una inscripción específica
UPDATE inscripciones
SET calificacion_final = 4.8
WHERE id_inscripcion = 1;

-- Actualizar el estado académico de un estudiante
UPDATE estudiantes
SET estado_academico = 'activo'
WHERE id_estudiante = 3;


-- ------------------------------------------------------------
-- DELETE
-- Elimina filas de una tabla.
-- IMPORTANTE: siempre usar WHERE para no borrar todos los datos.
-- Sin WHERE elimina TODAS las filas de la tabla.
-- ------------------------------------------------------------

-- Eliminar un estudiante por su identificación
DELETE FROM estudiantes
WHERE identificacion = 13423412;

-- Eliminar una inscripción específica
DELETE FROM inscripciones
WHERE id_inscripcion = 1;
