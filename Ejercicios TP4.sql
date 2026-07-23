--Por cada usuario listar el nombre, apellido y el nombre del tipo de usuario.
-- Select U.nombre, U.apellido, TU.TipoUsuario as tipo_usuario
-- FROM Usuarios U
-- INNER JOIN TiposUsuario TU ON TU.IDTipoUsuario=U.IDTipoUsuario

--Listar el ID, nombre, apellido y tipo de usuario de aquellos usuarios que sean del tipo 'Suscripción Free' o 'Suscripción Básica'
-- SELECT U.IDUsuario,U.Nombre,U.Apellido,TU.TipoUsuario
--     FROM Usuarios U
-- INNER JOIN TiposUsuario TU ON TU.IDTipoUsuario=U.IDTipoUsuario
-- WHERE TU.TipoUsuario IN('Suscripción Free','Suscripción Básica')

--Listar los nombres de archivos, extensión, tamaño expresado en Megabytes y el nombre del tipo de archivo.
--NOTA: En la tabla Archivos el tamaño está expresado en Bytes.
-- SELECT A.Nombre,A.Extension,A.Tamaño/1024 AS TamañoMB,TA.TipoArchivo AS NOMBRETIPOARCHIVO FROM Archivos A
-- INNER JOIN TiposArchivos TA ON TA.IDTipoArchivo=A.IDTipoArchivo

--Listar los nombres de archivos junto a la extensión con el siguiente formato 'NombreArchivo.extension'. Por ejemplo, 'Actividad.pdf'.
--Sólo listar aquellos cuyo tipo de archivo contenga los términos 'ZIP', 'Word', 'Excel', 'Javascript' o 'GIF'
-- SELECT A.Nombre+'.'+A.Extension as NombreArchivo 
--  FROM Archivos A
--  INNER JOIN TiposArchivos TA on TA.IDTipoArchivo=A.IDTipoArchivo
-- WHERE 
--     TA.TipoArchivo LIKE '%ZIP%' 
--     OR TA.TipoArchivo LIKE '%WORD%' 
--     OR TA.TipoArchivo LIKE '%EXCEL%' 
--     OR TA.TipoArchivo LIKE '%JAVASCRIPT%' 
--     OR TA.TipoArchivo LIKE '%GIF%'

--Listar los nombres de archivos, su extensión, el tamaño en megabytes y la fecha de creación de aquellos archivos que le pertenezcan al usuario dueño con nombre 'Michael' y apellido 'Williams'.

-- SELECT 
--     A.Nombre,A.Extension,Tamaño/1024 AS Megabytes, A.FechaCreacion
-- FROM Archivos A
-- INNER JOIN Usuarios U  ON U.IDUsuario = A.IDUsuarioDueño
-- WHERE U.Nombre='Michael' AND U.Apellido= 'Williams'

--Listar los datos completos del archivo más pesado del usuario dueño con nombre 'Michael' y apellido 'Williams'. Si hay varios archivos que cumplen esa condición, listarlos a todos.
-- SELECT 
--     A.Nombre,A.Extension,A.Tamaño AS Megabytes, A.FechaCreacion
-- FROM Archivos A
-- INNER JOIN Usuarios U  ON U.IDUsuario = A.IDUsuarioDueño
-- WHERE U.Nombre='Michael'
--     AND U.Apellido= 'Williams'AND A.Tamaño = (SELECT MAX(A2.Tamaño)
--         FROM Archivos A2
--         INNER JOIN Usuarios U2 
--             ON U2.IDUsuario = A2.IDUsuarioDueño
--         WHERE U2.Nombre = 'Michael'
--           AND U2.Apellido = 'Williams'
--     );

--7Listar nombres de archivos, extensión, tamaño en bytes, fecha de creación y de modifi cación, apellido y nombre del usuario dueño de aquellos archivos cuya descripción contengan el término 'empresa' o 'presupuesto'

-- SELECT A.Nombre,A.Extension,A.Tamaño,A.FechaCreacion,A.FechaUltimaModificacion,U.apellido,U.nombre FROM Archivos A 

-- INNER JOIN Usuarios U ON U.IDUsuario=A.IDUsuarioDueño

-- WHERE A.Descripcion LIKE '%empresa%' OR A.Descripcion LIKE '%presupuesto%'

--8 Listar las extensiones sin repetir de los archivos cuyos usuarios dueños tengan tipo de usuario 'Suscripción Plus', 'Suscripción Premium' o 'Suscripción Empresarial'

-- SELECT DISTINCT A.Extension,TU.TipoUsuario FROM Archivos A
-- INNER JOIN Usuarios U ON U.IDUsuario=A.IDUsuarioDueño
-- INNER JOIN TiposUsuario TU ON TU.IDTipoUsuario = U.IDTipoUsuario

-- WHERE TU.TipoUsuario IN ('Suscripción Plus','Suscripción Premium','Suscripción Empresarial')

--9Listar los apellidos y nombres de los usuarios dueños y el tamaño del archivo de los tres archivos con extensión 'zip' más pesados. Puede ocurrir que el mismo usuario aparezca varias veces en el listado.

-- SELECT TOP 3 U.Apellido,U.Nombre,A.Tamaño FROM Archivos A
-- INNER JOIN Usuarios U ON U.IDUsuario = A.IDUsuarioDueño
-- WHERE A.Extension = 'zip'
-- ORDER BY Tamaño DESC


/*Por cada archivo listar el nombre del archivo, la extensión, el tamaño en bytes, el nombre del tipo de archivo y el tamaño calculado en su mayor unidad calculada. Siendo Gigabytes si al menos pesa un gigabyte, Megabytes si al menos pesa un megabyte, Kilobyte si al menos pesa un kilobyte o en su defecto expresado en bytes.
Por ejemplo, si el archivo imagen.jpg pesa 40960 bytes entonces  debe fi gurar 40 en la columna Tamaño Calculado y 'Kilobytes' en la columna unidad.*/

-- SELECT A.Nombre,
--        A.Tamaño,
--        TA.TipoArchivo,
--         CASE 
--         WHEN A.Tamaño >= 1073741824 THEN A.Tamaño / 1073741824  -- GB
--         WHEN A.Tamaño >= 1048576 THEN A.Tamaño / 1048576        -- MB
--         WHEN A.Tamaño >= 1024 THEN A.Tamaño / 1024              -- KB
--         ELSE A.Tamaño                                           -- Bytes
--         END AS TamañoCalculado,
--         CASE 
--         WHEN A.Tamaño >= 1073741824 THEN 'Gigabytes'
--         WHEN A.Tamaño >= 1048576 THEN 'Megabytes'
--         WHEN A.Tamaño >= 1024 THEN 'Kilobytes'
--         ELSE 'Bytes'
--     END AS Unidad
--  From Archivos A

-- INNER JOIN TiposArchivos TA ON TA.IDTipoArchivo=A.IDTipoArchivo

-- 11 Listar los nombres de archivo y extensión de los archivos que han sido compartidos.

-- SELECT A.Nombre,A.Extension FROM Archivos A
-- INNER JOIN ArchivosCompartidos AC ON AC.IDArchivo=A.IDArchivo

-- 12 Listar los nombres de archivo y extensión de los archivos que han sido compartidos a usuarios con apellido 'Clarck' o 'Jones'

-- SELECT DISTINCT A.Nombre,A.Extension FROM Archivos A
-- INNER JOIN ArchivosCompartidos AC ON AC.IDArchivo=A.IDArchivo
-- INNER JOIN Usuarios U ON U.IDUsuario = AC.IDUsuario

-- WHERE U.Apellido IN ('Clarck','Jones')

-- 13 Listar los nombres de archivo, extensión, apellidos y nombres de los usuarios a quienes se le hayan compartido archivos con permiso de 'Escritura'

-- SELECT A.Nombre,A.Extension,U.Apellido,U.Nombre FROM Archivos A
-- INNER JOIN ArchivosCompartidos AC ON AC.IDArchivo=A.IDArchivo
-- INNER JOIN Usuarios U ON U.IDUsuario =AC.IDUsuario
-- INNER JOIN Permisos P ON P.IDPermiso=AC.IDPermiso
-- WHERE P.Nombre='Escritura'

--14 Listar todos los datos de los Archivos cuyos Dueños sean los usuarios con ID 1, 3, 5, 8, 9. Los registros deben estar ordenados por IDUsuarioDueño y Tamaño de forma ascendente.

-- SELECT * FROM Archivos A
-- WHERE A.IDUsuarioDueño IN (1,2,5,8,9)
-- ORDER BY A.IDUsuarioDueño ASC, A.Tamaño ASC

--Listar todos los datos de los tres Archivos de más bajo Tamaño que no se encuentren Eliminados.

-- SELECT TOP 3 * FROM Archivos A
-- WHERE A.Eliminado=0
-- ORDER BY A.Tamaño ASC

--16Listar los Archivos que estén Eliminados y la Fecha de Ultima Modifi cación sea menor o igual al año 2021 o bien no estén Eliminados y la Fecha de Ultima Modifi cación sean mayor al año 2021. Indicar todas las columnas excepto IDUsuarioDueño y Fecha de Creación. Ordenar por IDArchivo.

-- SELECT A.IDArchivo,A.Nombre,A.Extension,A.Descripcion,A.IDTipoArchivo,A.FechaUltimaModificacion,A.Eliminado FROM Archivos A
-- WHERE (A.Eliminado=1 AND YEAR(A.FechaUltimaModificacion) = 2021) OR (A.Eliminado=0 AND YEAR(A.FechaUltimaModificacion) > 2021)
-- ORDER BY A.IDArchivo DESC

--17 Listar los Archivos creados en el año 2023 indicando todas las columnas y además una llamada “DiaSemana” que devuelva a qué día de la semana (1-7) corresponde la fecha de creación del archivo. Ordenar los registros por la columna que contiene el día de la semana.

--DESAFÍO: crear otra columna llamada DiaSemanaEnLetras que contenga el día de la semana, pero en letras (suponiendo que la semana comienza en 1-DOMINGO). Por ejemplo, si la fecha del Archivo es 20/08/2023, la columna DiaSemana debe contener 1 y la columna DiaSemanaEnLetras debe contener DOMINGO.
-- SET LANGUAGE Spanish;

-- SELECT *,
--     CASE 
--         WHEN DATENAME(dw,A.FechaCreacion)= 'domingo' THEN 1
--         WHEN DATENAME(dw,A.FechaCreacion)= 'lunes' THEN 2
--         WHEN DATENAME(dw,A.FechaCreacion)= 'martes' THEN 3
--         WHEN DATENAME(dw,A.FechaCreacion)= 'miercoles' THEN 4
--         WHEN DATENAME(dw,A.FechaCreacion)= 'jueves' THEN 5
--         WHEN DATENAME(dw,A.FechaCreacion)= 'viernes' THEN 6
--         ELSE 7
--      END AS DiaSemana,
--     DATENAME(dw,a.FechaCreacion) DiaSemanaEnLetras
--  FROM Archivos A 
-- WHERE YEAR(A.FechaCreacion) = 2023

--18 Listar los Archivos que no estén Eliminados y cuyo mes de creación coincida con el mes actual (sin importar el año). NOTA: obtener el mes actual mediante una función, no forzar el valor.

-- SELECT * FROM Archivos A
-- WHERE a.Eliminado=0 AND MONTH(a.FechaCreacion)= MONTH(GETDATE())

--20 Listar los Archivos que no hayan sido creados por los Usuarios con ID 1, 2, ,5, 9 y 10. Indicar IDUsuarioDueño, IDArchivo, fecha de creación y Tamaño. Ordenar por IDUsuarioDueño.

-- SELECT A.IDUsuarioDueño,A.IDArchivo,A.FechaCreacion,A.Tamaño FROM Archivos A
-- WHERE A.IDUsuarioDueño NOT IN (1, 2,5, 9 , 10)
-- ORDER BY A.IDUsuarioDueño DESC

-- 21 Listar todos los datos de los Usuarios cuyos apellidos comienzan con J. Hacer la misma consulta para los Usuarios con apellido que comienza con J y el Nombre comienza con E. Ordenar los registros por IDUsuario.

-- SELECT * FROM Usuarios U
-- WHERE U.Apellido LIKE UPPER('j%') OR (u.Nombre LIKE UPPER('e%')and u.Apellido LIKE UPPER('j%'))

--22 Listar todos los datos de los Archivos que tengan el mayor Tamaño. En caso de empate se deben listar todos los Archivos con igual Tamaño.
--  SELECT * from Archivos A
-- WHERE A.Tamaño = (
--     Select MAX(Tamaño) FROM Archivos
-- )
