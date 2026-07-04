--Todos los usuarios indicando Apellido, Nombre.
--SELECT Nombre + ' ' + Apellido As nombreCompleto FROM Usuarios

--Todos los usuarios indicando Apellido y Nombre con el formato: [Apellido], [Nombre] (ordenados por Apellido en forma descendente). 
-- SELECT Nombre , Apellido FROM Usuarios
-- ORDER BY Apellido DESC

--Los usuarios cuyo IDTipoUsuario sea 5 (indicando Nombre, Apellido)
-- SELECT nombre, apellido FROM Usuarios U 
-- WHERE IDTipoUsuario =5

--El último usuario del listado en orden alfabético (ordenado por Apellido y luego por Nombre). Indicar IDUsuario, Apellido y Nombre.
-- SELECT TOP 1 IDUsuario, apellido, nombre FROM Usuarios AS U
-- ORDER BY U.apellido DESC, U.nombre DESC;

--Los archivos cuyo año de creación haya sido 2021 (Indicar Nombre, Extensión y Fecha de creación).
-- SELECT Nombre,Extension,FechaCreacion FROM Archivos
-- WHERE YEAR(FechaCreacion)=2021

--Todos los usuarios con el siguiente formato Apellido, Nombre en una nueva columna llamada ApellidoYNombre, en orden alfabético.
-- SELECT Apellido+' '+Nombre AS ApellidoYNombre FROM Usuarios
-- ORDER BY ApellidoYNombre ASC

-- --Todos los archivos, indicando el semestre en el cual se produjo su fecha de creación. Indicar Nombre, Extensión, Fecha de Creación y la frase “Primer Semestre” o “Segundo Semestre” según corresponda.
-- SELECT Nombre,Extension,FechaCreacion,
--  CASE 
--  WHEN MONTH(FechaCreacion) <=6 THEN 'Primer Semestre'
--  ELSE 'Segundo Semestre'
--  END AS Semestre
-- FROM Archivos

--Ídem al punto anterior, pero ordenarlo por semestre y fecha de creación.
-- SELECT 
--     Nombre,
--     Extension,
--     FechaCreacion,
--     CASE 
--         WHEN MONTH(FechaCreacion) <=6 THEN 'Primer Semestre'
--         ELSE 'Segundo Semestre'
--     END AS Semestre
-- FROM Archivos

-- ORDER by
--     Semestre ASC,
--     FechaCreacion DESC

--Todas las Extensiones de los archivos creados. NOTA: no se pueden repetir.
-- SELECT DISTINCT Extension FROM Archivos

--Todos los archivos que no estén eliminados. Indicar IDArchivo, IDUsuarioDueño, Fecha de Creación y Tamaño del archivo. Ordenar los resultados por Fecha de Creación (del más reciente al más antiguo).
-- SELECT IDArchivo, IDUsuarioDueño,fechaCreacion,Tamaño FROM Archivos
-- WHERE Eliminado = 0
-- ORDER BY FechaCreacion DESC

--Todos los archivos que estén eliminados cuyo Tamaño del archivo se encuentre entre 40960 y 204800 (ambos inclusive). Indicar el valor de todas las columnas. 
-- SELECT * 
-- FROM Archivos
-- WHERE Eliminado = 1
--   AND Tamaño BETWEEN 40960 AND 204800;

-- SELECT
--     SUM(Tamaño) AS Total 
-- FROM Archivos
-- WHERE Eliminado=1 AND Tamaño <= 204800 AND Tamaño >= 40960

--Listar los meses del año en los que se crearon los archivos entre los años 2020 y 2022 (ambos inclusive). NOTA: no indicar más de una vez el mismo mes.

-- SELECT DISTINCT DATENAME(mm,fechaCreacion) AS Meses FROM Archivos
-- WHERE YEAR(FechaCreacion) BETWEEN 2020 AND 2022

-- SET LANGUAGE Spanish;

-- SELECT DISTINCT 
--     DATENAME(MONTH, FechaCreacion) AS Mes,
--     MONTH(FechaCreacion) AS NumeroMes
-- FROM Archivos
-- WHERE YEAR(FechaCreacion) BETWEEN 2020 AND 2022
-- ORDER BY NumeroMes;

--Indicar los distintos ID de los Usuarios Dueños de archivos que nunca modificaron sus archivos y que no se encuentren eliminados. NOTA: no se pueden repetir.
-- SELECT DISTINCT A.IDUsuarioDueño, U.nombre FROM Archivos A

-- INNER JOIN Usuarios U ON U.IDUsuario = A.IDUsuarioDueño -- OPCIONAL
-- WHERE A.FechaCreacion = A.FechaUltimaModificacion AND A.Eliminado=0

--Listar todos los datos de los Archivos cuyos Dueños sean los usuarios con ID 1, 3, 5, 8, 9. Los registros deben estar ordenados por IDUsuarioDueño y Tamaño de forma ascendente.
-- SELECT * FROM Archivos
-- WHERE IDUsuarioDueño IN(1, 3, 5, 8, 9)
-- ORDER BY IDUsuarioDueño ASC, Tamaño ASC

--Listar todos los datos de los tres Archivos de más bajo Tamaño que no se encuentren Eliminados.
-- SELECT TOP 3 * FROM Archivos
-- WHERE Eliminado=0
-- ORDER BY Tamaño ASC

--Listar los Archivos que estén Eliminados y la Fecha de Ultima Modifi cación sea menor o igual al año 2021 o bien no estén Eliminados y la Fecha de Ultima Modifi cación sean mayor al año 2021. Indicar todas las columnas excepto IDUsuarioDueño y Fecha de Creación. Ordenar por IDArchivo.

-- SELECT IDArchivo,Nombre,Extension,Descripcion,IDTipoArchivo,Tamaño,FechaUltimaModificacion FROM Archivos
-- WHERE (Eliminado=1 AND YEAR(FechaUltimaModificacion) <= 2021) OR
--      (Eliminado=0 AND YEAR(FechaUltimaModificacion) >= 2021)
-- ORDER BY IDArchivo

--Listar los Archivos creados en el año 2023 indicando todas las columnas y además una llamada “DiaSemana” que devuelva a qué día de la semana (1-7) corresponde la fecha de creación del archivo. Ordenar los registros por la columna que contiene el día de la semana.
 --DESAFÍO: crear otra columna llamada DiaSemanaEnLetras que contenga el día de la semana, pero en letras (suponiendo que la semana comienza en 1-DOMINGO). Por ejemplo, si la fecha del Archivo es 20/08/2023, la columna DiaSemana debe contener 1 y la columna DiaSemanaEnLetras debe contener DOMINGO.
-- SELECT *,
--     CASE
--         WHEN DATENAME (WEEKDAY , fechaCreacion) = 'lunes'  THEN 2
--         WHEN DATENAME (WEEKDAY , fechaCreacion) = 'martes'  THEN 3
--         WHEN DATENAME (WEEKDAY , fechaCreacion) = 'miercoles'  THEN 4
--         WHEN DATENAME (WEEKDAY , fechaCreacion) = 'jueves'  THEN 5
--         WHEN DATENAME (WEEKDAY , fechaCreacion) = 'viernes'  THEN 6
--         WHEN DATENAME (WEEKDAY , fechaCreacion) = 'sabado'  THEN 7
--         WHEN DATENAME (WEEKDAY , fechaCreacion) = 'domingo'  THEN 1
--         END AS diasemanal,
--     DATENAME (WEEKDAY , fechaCreacion) AS dia
-- FROM Archivos
-- WHERE YEAR(FechaCreacion)= 2023
-- ORDER BY diasemanal

--Listar los Archivos que no estén Eliminados y cuyo mes de creación coincida con el mes actual (sin importar el año). NOTA: obtener el mes actual mediante una función, no forzar el valor.

-- SELECT * FROM Archivos
-- WHERE Eliminado=0 AND MONTH(fechaCreacion) = MONTH(GETDATE())

--Listar los Archivos que no hayan sido creados por los Usuarios con ID 1, 2, ,5, 9 y 10. Indicar IDUsuarioDueño, IDArchivo, fecha de creación y Tamaño. Ordenar por IDUsuarioDueño.
-- SELECT IDUsuarioDueño,IDArchivo,FechaCreacion,Tamaño FROM Archivos
-- WHERE IDUsuarioDueño not in (1, 2,5, 9 ,10)

-- ORDER BY IDUsuarioDueño ASC

--Listar todos los datos de los Usuarios cuyos apellidos comienzan con J. Hacer la misma consulta para los Usuarios con apellido que comienza con J y el Nombre comienza con E. Ordenar los registros por IDUsuario.

-- SELECT * FROM Usuarios
-- WHERE Apellido like 'J%' AND Nombre like 'E%'

-- ORDER BY IDUsuario

--Listar todos los datos de los Archivos que tengan el mayor Tamaño. En caso de empate se deben listar todos los Archivos con igual Tamaño.

-- SELECT 
--     *
-- FROM Archivos
-- WHERE Tamaño= (
--     Select MAX(Tamaño)
--      FROM Archivos
--     )
