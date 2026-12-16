CREATE OR ALTER PROCEDURE dbo.RegistrarReserva
 @sujeto nvarchar(255), @salaId int, @inicio datetime2(3), @fin datetime2(3), @personas int
AS
BEGIN
 SET NOCOUNT ON;
 SET XACT_ABORT ON;
 BEGIN TRY
  BEGIN TRANSACTION;
  DECLARE @resultado int, @aforo int, @uid int, @reserva int,
          @recurso nvarchar(255)=CONCAT('agenda:',@salaId);
  EXEC @resultado=sys.sp_getapplock @Resource=@recurso, @LockMode='Exclusive',
       @LockOwner='Transaction', @LockTimeout=5000;
  IF @resultado<0 THROW 51005,'Agenda ocupada, vuelva a intentar.',1;
  SELECT @uid=id FROM dbo.Usuario WITH(HOLDLOCK) WHERE sujeto=@sujeto AND activo=1;
  IF @uid IS NULL THROW 51003,'Perfil inexistente o inactivo.',1;
  SELECT @aforo=aforo FROM dbo.Sala WITH(HOLDLOCK) WHERE id=@salaId AND activa=1;
  IF @aforo IS NULL THROW 51004,'Sala no disponible.',1;
  IF @inicio IS NULL OR @fin IS NULL OR @inicio<=SYSUTCDATETIME() OR @fin<=@inicio
     OR @personas IS NULL OR @personas<1 OR @personas>@aforo
    THROW 51000,'Revise fechas y aforo.',1;
  IF EXISTS(SELECT 1 FROM dbo.Reserva WHERE salaId=@salaId AND cancelada IS NULL
             AND inicio<@fin AND fin>@inicio)
    THROW 51009,'El horario se cruza con otra reserva.',1;
  INSERT dbo.Reserva(usuarioId,salaId,inicio,fin,personas) VALUES(@uid,@salaId,@inicio,@fin,@personas);
  SET @reserva=CONVERT(int,SCOPE_IDENTITY());
  COMMIT TRANSACTION;
  SELECT @reserva AS id, @salaId AS salaId, @inicio AS inicio, @fin AS fin, @personas AS personas;
 END TRY
 BEGIN CATCH
  IF @@TRANCOUNT>0 ROLLBACK TRANSACTION;
  THROW;
 END CATCH
END;
