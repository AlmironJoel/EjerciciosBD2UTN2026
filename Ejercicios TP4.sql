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
SELECT 
    A.Nombre,A.Extension,A.Tamaño AS Megabytes, A.FechaCreacion
FROM Archivos A
INNER JOIN Usuarios U  ON U.IDUsuario = A.IDUsuarioDueño
WHERE U.Nombre='Michael'
    AND U.Apellido= 'Williams'AND A.Tamaño = (SELECT MAX(A2.Tamaño)
        FROM Archivos A2
        INNER JOIN Usuarios U2 
            ON U2.IDUsuario = A2.IDUsuarioDueño
        WHERE U2.Nombre = 'Michael'
          AND U2.Apellido = 'Williams'
    );