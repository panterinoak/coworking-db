INSERT dbo.Sala(nombre,aforo)
SELECT nombre,aforo FROM (VALUES (N'Barranco',4),(N'Miraflores',8),(N'Surco',12)) AS catalogo(nombre,aforo)
WHERE NOT EXISTS(SELECT 1 FROM dbo.Sala s WHERE s.nombre=catalogo.nombre);
IF NOT EXISTS(SELECT 1 FROM dbo.Usuario WHERE sujeto=N'semilla-inactiva')
 INSERT dbo.Usuario(sujeto,nombre,activo) VALUES(N'semilla-inactiva',N'Ejemplo sin acceso',0);
