-- Tras la prueba, ambos recuentos deben valer cero.
SELECT COUNT_BIG(*) AS cruces FROM dbo.Reserva a JOIN dbo.Reserva b
 ON a.salaId=b.salaId AND a.id<b.id AND a.inicio<b.fin AND b.inicio<a.fin
 WHERE a.cancelada IS NULL AND b.cancelada IS NULL;
SELECT COUNT_BIG(*) AS exceso FROM dbo.Reserva r JOIN dbo.Sala s ON r.salaId=s.id
 WHERE r.cancelada IS NULL AND r.personas>s.aforo;
SELECT id,salaId,inicio,fin,personas,cancelada FROM dbo.Reserva ORDER BY id DESC;
