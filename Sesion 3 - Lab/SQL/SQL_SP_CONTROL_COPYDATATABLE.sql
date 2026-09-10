DROP PROCEDURE IF EXISTS dbo.SP_UpsertControlCopyDataTable;
GO
 
CREATE PROCEDURE dbo.SP_UpsertControlCopyDataTable
    @PI_WorkSpaceID              VARCHAR(50)   = NULL,
    @PI_WorkSpaceName            VARCHAR(200)  = NULL,
    @PI_RunIDOrchestrator        VARCHAR(50)   = NULL,
    @PI_DateExecution            VARCHAR(20)   = NULL,
    @PI_HourExecution            VARCHAR(20)   = NULL,
    @PI_RunIDExecutor            VARCHAR(50)   = NULL,
    @PI_CopyDataActivityRunID    VARCHAR(50)   = NULL,
    @NameTable                   VARCHAR(200)  = NULL,
    @NameLH                      VARCHAR(200)  = NULL,
    @NameTableLH                 VARCHAR(200)  = NULL,
    @FrequencyTableType          VARCHAR(50)   = NULL,
    @LoadType                    VARCHAR(50)   = NULL,
    @TypeTableLH                 VARCHAR(50)   = NULL,
    @DataReadKB                  VARCHAR(30)   = NULL,
    @DataReadMB                  VARCHAR(30)   = NULL,
    @DataWrittenKB               VARCHAR(30)   = NULL,
    @DataWrittenMB               VARCHAR(30)   = NULL,
    @RowsRead                    VARCHAR(30)   = NULL,
    @RowsCopied                  VARCHAR(30)   = NULL,
    @CopyDurationSecond          VARCHAR(20)   = NULL,
    @Q_InsertCurrentDay          VARCHAR(10)   = NULL
AS
BEGIN
    SET NOCOUNT ON;
 
    -- Validacion propia de los campos que forman la llave del MERGE. Si esto
    -- dispara, revisa la actividad Stored Procedure del pipeline: casi siempre
    -- significa que el parametro nombrado abajo no quedo mapeado, o su expresion
    -- devolvio vacio/NULL.
    IF (NULLIF(@NameTableLH, '') IS NULL) OR (NULLIF(@PI_DateExecution, '') IS NULL)
    BEGIN
        DECLARE @ErrorMsg VARCHAR(500) =
            'SP_UpsertControlCopyDataTable: faltan parametros obligatorios para el MERGE. '
            + 'NameTableLH=[' + ISNULL(@NameTableLH, 'NULL') + '], '
            + 'PI_DateExecution=[' + ISNULL(@PI_DateExecution, 'NULL') + ']. '
            + 'Verifica que ambos esten mapeados con un valor no vacio en la actividad '
            + 'Stored Procedure del pipeline.';
        THROW 51000, @ErrorMsg, 1;
    END
 
    MERGE INTO dbo.control_copydatatable AS tgt
    USING (
        SELECT
            @NameTableLH AS NameTableLH,
            TRY_CONVERT(date, NULLIF(@PI_DateExecution, '')) AS PI_DateExecution
    ) AS src
        ON  tgt.NameTableLH      = src.NameTableLH
        AND tgt.PI_DateExecution = src.PI_DateExecution
 
    -- Ya se cargo esta tabla hoy: se actualiza el registro y sube el contador de recargas
    WHEN MATCHED THEN
        UPDATE SET
            PI_WorkSpaceID           = @PI_WorkSpaceID,
            PI_WorkSpaceName         = @PI_WorkSpaceName,
            PI_RunIDOrchestrator     = @PI_RunIDOrchestrator,
            PI_HourExecution         = @PI_HourExecution,
            PI_RunIDExecutor         = @PI_RunIDExecutor,
            PI_CopyDataActivityRunID = @PI_CopyDataActivityRunID,
            NameTable                = @NameTable,
            NameLH                   = @NameLH,
            FrequencyTableType       = @FrequencyTableType,
            LoadType                 = @LoadType,
            TypeTableLH              = @TypeTableLH,
            DataReadKB               = TRY_CAST(NULLIF(@DataReadKB, '') AS BIGINT),
            DataReadMB               = TRY_CAST(NULLIF(@DataReadMB, '') AS DECIMAL(18,3)),
            DataWrittenKB            = TRY_CAST(NULLIF(@DataWrittenKB, '') AS BIGINT),
            DataWrittenMB            = TRY_CAST(NULLIF(@DataWrittenMB, '') AS DECIMAL(18,3)),
            RowsRead                 = TRY_CAST(NULLIF(@RowsRead, '') AS BIGINT),
            RowsCopied               = TRY_CAST(NULLIF(@RowsCopied, '') AS BIGINT),
            CopyDurationSecond       = TRY_CAST(NULLIF(@CopyDurationSecond, '') AS INT),
            Q_InsertCurrentDay       = tgt.Q_InsertCurrentDay + 1
 
    -- Primera carga de esta tabla en el dia: se inserta con el contador en 1
    WHEN NOT MATCHED THEN
        INSERT (
            PI_WorkSpaceID, PI_WorkSpaceName, PI_RunIDOrchestrator, PI_DateExecution,
            PI_HourExecution, PI_RunIDExecutor, PI_CopyDataActivityRunID,
            NameTable, NameLH, NameTableLH,
            FrequencyTableType, LoadType, TypeTableLH,
            DataReadKB, DataReadMB, DataWrittenKB, DataWrittenMB,
            RowsRead, RowsCopied, CopyDurationSecond,
            Q_InsertCurrentDay
        )
        VALUES (
            @PI_WorkSpaceID, @PI_WorkSpaceName, @PI_RunIDOrchestrator,
            TRY_CONVERT(date, NULLIF(@PI_DateExecution, '')),
            @PI_HourExecution, @PI_RunIDExecutor, @PI_CopyDataActivityRunID,
            @NameTable, @NameLH, @NameTableLH,
            @FrequencyTableType, @LoadType, @TypeTableLH,
            TRY_CAST(NULLIF(@DataReadKB, '') AS BIGINT),
            TRY_CAST(NULLIF(@DataReadMB, '') AS DECIMAL(18,3)),
            TRY_CAST(NULLIF(@DataWrittenKB, '') AS BIGINT),
            TRY_CAST(NULLIF(@DataWrittenMB, '') AS DECIMAL(18,3)),
            TRY_CAST(NULLIF(@RowsRead, '') AS BIGINT),
            TRY_CAST(NULLIF(@RowsCopied, '') AS BIGINT),
            TRY_CAST(NULLIF(@CopyDurationSecond, '') AS INT),
            1
        );
END
GO