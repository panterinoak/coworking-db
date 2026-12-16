# Coworking | SQL Server
Con SQL Server 2022 en una base nueva de nombre Coworking, ejecute en orden los tres archivos de ddl y luego dml/04-inicial.sql. Ejecute cada archivo como lote independiente. El instalador de coworking-api automatiza la creación de la base, los lotes y los permisos de una cuenta local restringida. Mantenga las carpetas de ambos repositorios juntas.

## Diagrama de datos
```mermaid
erDiagram
  Usuario ||--o{ Reserva : realiza
  Sala ||--o{ Reserva : recibe
  Usuario {
    int id PK
    nvarchar sujeto UK
    nvarchar nombre
    bit activo
  }
  Sala {
    int id PK
    nvarchar nombre UK
    int aforo
    bit activa
  }
  Reserva {
    int id PK
    int usuarioId FK
    int salaId FK
    datetime2 inicio
    datetime2 fin
    int personas
    datetime2 creada
    datetime2 cancelada
  }
```

## Decisiones
Se usa UTC y el intervalo [inicio,fin). Una cancelación conserva el historial. El procedimiento serializa los registros por sala mediante sp_getapplock y confirma antes de responder. Todas las altas deben pasar por él. El usuario de la aplicación carece de permiso INSERT en Reserva. La carga inicial es repetible y no elimina datos. Los scripts de creación no migran tablas antiguas.

Tras ejecutar npm run smoke en la API, ejecute verificar.sql como administrador local en Coworking. Ambos indicadores deben ser cero. Revise el historial para detectar si las solicitudes se enviaron de verdad. El índice filtrado excluye las cancelaciones y permite buscar por sala y por límite de inicio. Compruebe su plan real con datos representativos antes de afirmar mejoras de rendimiento.
