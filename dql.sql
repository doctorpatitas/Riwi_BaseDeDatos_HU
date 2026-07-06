-- ============================================================
-- DQL - Data Query Language (Lenguaje de Consulta de Datos)
-- ============================================================
-- Se usa exclusivamente para CONSULTAR y recuperar datos.
-- No modifica nada en la base de datos.
--
-- Comando principal:
--   SELECT  → Recupera datos de una o varias tablas
--
-- Cláusulas más usadas:
--   FROM        → Indica de qué tabla se traen los datos
--   WHERE       → Filtra filas según una condición
--   JOIN        → Une dos o más tablas por una columna en común
--   GROUP BY    → Agrupa filas para aplicar funciones de agregación
--   HAVING      → Filtra grupos (equivale a WHERE pero para grupos)
--   ORDER BY    → Ordena los resultados
--
-- Funciones de agregación:
--   AVG()   → Promedio
--   COUNT() → Cuenta filas
--   SUM()   → Suma
--   MAX()   → Valor máximo
--   MIN()   → Valor mínimo
--   ROUND() → Redondea un número decimal
-- ============================================================


-- ------------------------------------------------------------
-- SELECT básico
-- Trae todas las columnas de una tabla
-- ------------------------------------------------------------
SELECT * FROM estudiantes;
SELECT * FROM docentes;
SELECT * FROM cursos;
SELECT * FROM inscripciones;


-- ------------------------------------------------------------
-- JOIN
-- Une dos o más tablas usando una columna en común.
-- La tabla del FROM es el punto de partida.
-- Cada JOIN agrega una tabla más al resultado.
--
-- Estructura:
--   SELECT columnas
--   FROM tabla1
--   JOIN tabla2 ON tabla1.columna_comun = tabla2.columna_comun
--   JOIN tabla3 ON tabla2.columna_comun = tabla3.columna_comun;
-- ------------------------------------------------------------

-- Listar todos los estudiantes con sus inscripciones y cursos
-- inscripciones actúa como puente entre estudiantes y cursos
SELECT
    estudiantes.nombre_completo,
    cursos.nombre,
    inscripciones.fecha_inscripcion,
    inscripciones.calificacion_final
FROM estudiantes
JOIN inscripciones ON estudiantes.id_estudiante = inscripciones.id_estudiante
JOIN cursos        ON inscripciones.id_curso     = cursos.id_curso;


-- ------------------------------------------------------------
-- WHERE
-- Filtra filas según una condición.
-- Se evalúa antes de GROUP BY.
-- ------------------------------------------------------------

-- Listar cursos dictados por docentes con más de 5 años de experiencia
SELECT
    docentes.nombre_completo,
    cursos.nombre,
    docentes.anios_experiencia
FROM docentes
JOIN cursos ON docentes.id_docente = cursos.id_docente
WHERE docentes.anios_experiencia > 5;


-- ------------------------------------------------------------
-- GROUP BY + AVG
-- GROUP BY agrupa las filas por una columna.
-- AVG() calcula el promedio del grupo.
-- Siempre que uses una función de agregación necesitas GROUP BY.
-- ------------------------------------------------------------

-- Obtener promedio de calificaciones por curso
SELECT
    cursos.nombre,
    AVG(inscripciones.calificacion_final) AS promedio
FROM inscripciones
JOIN cursos ON inscripciones.id_curso = cursos.id_curso
GROUP BY cursos.nombre;


-- ------------------------------------------------------------
-- HAVING
-- Filtra grupos después de aplicar GROUP BY.
-- La diferencia con WHERE: WHERE filtra filas, HAVING filtra grupos.
-- ------------------------------------------------------------

-- Mostrar estudiantes inscritos en más de un curso
SELECT
    estudiantes.nombre_completo
FROM estudiantes
JOIN inscripciones ON estudiantes.id_estudiante = inscripciones.id_estudiante
GROUP BY estudiantes.nombre_completo
HAVING COUNT(*) > 1;

-- Consultar cursos con más de 2 estudiantes inscritos
SELECT
    cursos.nombre,
    COUNT(*) AS total_estudiantes
FROM inscripciones
JOIN cursos ON inscripciones.id_curso = cursos.id_curso
GROUP BY cursos.nombre
HAVING COUNT(*) > 2;


-- ------------------------------------------------------------
-- SUBCONSULTAS
-- Una consulta dentro de otra consulta.
-- La consulta interna se ejecuta primero y su resultado
-- es usado por la consulta externa.
-- ------------------------------------------------------------

-- Estudiantes cuya calificación promedio sea mayor al promedio general
SELECT
    estudiantes.nombre_completo,
    AVG(inscripciones.calificacion_final) AS mi_promedio
FROM estudiantes
JOIN inscripciones ON estudiantes.id_estudiante = inscripciones.id_estudiante
GROUP BY estudiantes.nombre_completo
HAVING AVG(inscripciones.calificacion_final) > (
    -- Subconsulta: calcula el promedio general de todas las calificaciones
    SELECT AVG(calificacion_final) FROM inscripciones
);

-- Nombres de carreras con estudiantes inscritos en cursos del semestre >= 2
-- Usando IN: filtra si el valor está dentro del resultado de la subconsulta
SELECT DISTINCT carrera
FROM estudiantes
WHERE id_estudiante IN (
    SELECT id_estudiante
    FROM inscripciones
    WHERE id_curso IN (
        SELECT id_curso FROM cursos WHERE semestre >= 2
    )
);


-- ------------------------------------------------------------
-- FUNCIONES NUMÉRICAS
-- ROUND(valor, decimales) → redondea
-- SUM()  → suma total
-- MAX()  → valor más alto
-- MIN()  → valor más bajo
-- COUNT() → cuenta filas
-- ------------------------------------------------------------

SELECT
    COUNT(*)                                        AS total_inscripciones,
    ROUND(AVG(calificacion_final), 2)               AS promedio_general,
    MAX(calificacion_final)                         AS nota_mas_alta,
    MIN(calificacion_final)                         AS nota_mas_baja,
    SUM(calificacion_final)                         AS suma_calificaciones
FROM inscripciones;
