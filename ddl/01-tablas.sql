IF OBJECT_ID('dbo.Usuario','U') IS NULL
CREATE TABLE dbo.Usuario(
 id int IDENTITY PRIMARY KEY,
 sujeto nvarchar(255) COLLATE Latin1_General_100_BIN2 NOT NULL UNIQUE,
 nombre nvarchar(80) NOT NULL,
 activo bit NOT NULL DEFAULT 1
);
IF OBJECT_ID('dbo.Sala','U') IS NULL
CREATE TABLE dbo.Sala(
 id int IDENTITY PRIMARY KEY,
 nombre nvarchar(80) NOT NULL UNIQUE,
 aforo int NOT NULL CHECK(aforo BETWEEN 1 AND 500),
 activa bit NOT NULL DEFAULT 1
);
IF OBJECT_ID('dbo.Reserva','U') IS NULL
CREATE TABLE dbo.Reserva(
 id int IDENTITY PRIMARY KEY,
 usuarioId int NOT NULL REFERENCES dbo.Usuario(id),
 salaId int NOT NULL REFERENCES dbo.Sala(id),
 inicio datetime2(3) NOT NULL,
 fin datetime2(3) NOT NULL,
 personas int NOT NULL CHECK(personas BETWEEN 1 AND 500),
 creada datetime2(3) NOT NULL DEFAULT SYSUTCDATETIME(),
 cancelada datetime2(3) NULL,
 CONSTRAINT CK_periodo CHECK(fin>inicio)
);
