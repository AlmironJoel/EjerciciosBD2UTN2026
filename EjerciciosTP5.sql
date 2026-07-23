 --1 /*La cantidad de archivos con extensión zip.*/
-- SELECT COUNT(A.Extension) as CantidadZip FROM Archivos A
-- WHERE Extension = 'zip'

--2 La cantidad de archivos que fueron modifi cados y, por lo tanto, su fecha de última modifi cación no es la misma que la fecha de creación.

-- SELECT COUNT(*)AS CONTADOR FROM Archivos A
-- WHERE A.FechaCreacion != A.FechaUltimaModificacion

--3 La fecha de creación más antigua de los archivos con extensión pdf.
-- SELECT MIN(A.FechaCreacion) AS FECHAANTIGUA FROM Archivos A

--4 La cantidad de extensiones distintas cuyos archivos tienen en su nombre o en su descripción la palabra 'Informe' o 'Documento'.
-- SELECT  COUNT(DISTINCT A.Extension)AS Cantidad FROM Archivos A
-- WHERE A.Descripcion LIKE '%Informe%'
--    OR A.Descripcion LIKE '%Documento%'
--    OR A.Nombre LIKE '%Informe%'
--    OR A.Nombre LIKE '%Documento%'

--5 El promedio de tamaño (expresado en Megabytes) de los archivos con extensión 'doc', 'docx', 'xls', 'xlsx'.
-- SELECT COUNT(*) AS CONTADOR,AVG(A.Tamaño/1024) AS promedioMegas,SUM(A.Tamaño/1024) AS TOTAL FROM Archivos A
-- WHERE A.Extension IN('doc', 'docx', 'xls', 'xlsx')

--6 La cantidad de archivos que le fueron compartidos al usuario con apellido 'Clarck'

-- SELECT COUNT(*) as cantidadArchivos FROM Archivos A
-- INNER JOIN ArchivosCompartidos AC ON AC.IDArchivo = A.IDArchivo
-- INNER JOIN Usuarios U ON U.IDUsuario = AC.IDUsuario
-- WHERE U.Apellido = 'Clarck'

--7 La cantidad de tipos de usuario que tienen asociado usuarios que registren, como dueños, archivos con extensión pdf.
SELECT TU.TipoUsuario,COUNT(*) FROM Archivos A
INNER JOIN Usuarios U ON U.IDUsuario=A.IDUsuarioDueño
INNER JOIN TiposUsuario TU ON TU.IDTipoUsuario = U.IDTipoUsuario
WHERE A.Extension = 'pdf'

GROUP BY tu.TipoUsuario