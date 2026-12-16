IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID('dbo.Reserva') AND name='IX_sala_activa')
 CREATE INDEX IX_sala_activa ON dbo.Reserva(salaId,inicio) INCLUDE(fin,personas) WHERE cancelada IS NULL;
IF NOT EXISTS(SELECT 1 FROM sys.indexes WHERE object_id=OBJECT_ID('dbo.Reserva') AND name='IX_historial')
 CREATE INDEX IX_historial ON dbo.Reserva(usuarioId,inicio DESC) INCLUDE(salaId,fin,cancelada,personas);
