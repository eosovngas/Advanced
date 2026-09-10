DROP TABLE IF EXISTS dbo.control_copydatatable;
GO
 
CREATE TABLE dbo.control_copydatatable
(
    PI_WorkSpaceID                  VARCHAR(50)     NULL,   -- ID del workspace de Fabric
    PI_WorkSpaceName                VARCHAR(200)    NULL,   -- Nombre del workspace
    PI_RunIDOrchestrator            VARCHAR(50)     NULL,   -- RunID del pipeline orquestador
    PI_DateExecution                DATE            NULL,   -- Fecha de la ejecucion del pipeline
    PI_HourExecution                VARCHAR(20)     NULL,   -- Hora de inicio del pipeline
    PI_RunIDExecutor                VARCHAR(50)     NULL,   -- RunID del pipeline ejecutor (el que contiene el Copy Data)
    PI_CopyDataActivityRunID        VARCHAR(50)     NULL,   -- RunID propio de la actividad Copy Data
    NameTable                       VARCHAR(200)    NULL,   -- Nombre de la tabla/objeto de origen
    NameLH                          VARCHAR(200)    NULL,   -- Lakehouse de destino
    NameTableLH                     VARCHAR(200)    NULL,   -- Tabla destino en el Lakehouse (bronze_...)
    FrequencyTableType              VARCHAR(50)     NULL,   -- Frecuencia de carga (Carga Diaria, etc.)
    LoadType                        VARCHAR(50)     NULL,   -- Tipo de carga (FULL, INCREMENTAL, etc.)
    TypeTableLH                     VARCHAR(50)     NULL,   -- Tipo de tabla en el Lakehouse (Managed/External)
    DataReadKB                      BIGINT          NULL,   -- Datos leidos, en KB
    DataReadMB                      DECIMAL(18,3)   NULL,   -- Datos leidos, en MB
    DataWrittenKB                   BIGINT          NULL,   -- Datos escritos, en KB
    DataWrittenMB                   DECIMAL(18,3)   NULL,   -- Datos escritos, en MB
    RowsRead                        BIGINT          NULL,   -- Filas leidas del origen
    RowsCopied                      BIGINT          NULL,   -- Filas copiadas al destino
    CopyDurationSecond              INT             NULL,   -- Duracion del Copy Data, en segundos
    Q_InsertCurrentDay              INT             NULL    -- Contador de recargas de esta tabla en el dia
);
GO