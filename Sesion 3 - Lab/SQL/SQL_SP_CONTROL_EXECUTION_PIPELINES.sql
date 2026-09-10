DROP PROCEDURE IF EXISTS dbo.SP_UpsertControlExecutionPipeline;
GO

CREATE PROCEDURE dbo.SP_UpsertControlExecutionPipeline
    @PI_WorkspaceID         VARCHAR(50)   = NULL,
    @PI_WorkspaceName       VARCHAR(200)  = NULL,
    @PI_ID                  VARCHAR(50)   = NULL,
    @PI_Name                VARCHAR(200)  = NULL,
    @PI_Description         VARCHAR(1000) = NULL,
    @PI_GroupID             VARCHAR(50)   = NULL,
    @PI_RunID               VARCHAR(50),
    @PI_Status              VARCHAR(50)   = NULL,
    @PI_ReturnValueMsj      VARCHAR(4000) = NULL,
    @PI_Trigger             VARCHAR(50)   = NULL,
    @PI_TriggerTime         VARCHAR(50)   = NULL,
    @PI_TriggerType         VARCHAR(50)   = NULL,
    @PI_DateInitExecution   VARCHAR(20)   = NULL,
    @PI_DayExecution        VARCHAR(20)   = NULL,
    @PI_MonthExecution      VARCHAR(20)   = NULL,
    @PI_MonthNumExecution   VARCHAR(20)   = NULL,
    @PI_YearExecution       VARCHAR(20)   = NULL,
    @PI_HourInitExecution   VARCHAR(20)   = NULL,
    @PI_DateEndExecution    VARCHAR(20)   = NULL,
    @PI_HourEndExecution    VARCHAR(20)   = NULL
AS
BEGIN
    SET NOCOUNT ON;

    MERGE INTO dbo.control_execution_pipelines AS tgt
    USING (SELECT @PI_RunID AS PI_RunID) AS src
        ON tgt.PI_RunID = src.PI_RunID

    -- Ya existe una fila para este RunID (llamada SUCCESS o FAILED que sigue
    -- a la llamada RUN inicial): solo se actualiza el cierre de la ejecucion.
    WHEN MATCHED THEN
        UPDATE SET
            PI_Status           = @PI_Status,
            PI_ReturnValueMsj    = @PI_ReturnValueMsj,
            PI_DateEndExecution  = TRY_CONVERT(date, NULLIF(@PI_DateEndExecution, '')),
            PI_HourEndExecution  = NULLIF(@PI_HourEndExecution, '')

    -- No existe fila todavia para este RunID (primera llamada, estado RUN):
    -- se inserta el registro completo con el cierre en NULL.
    WHEN NOT MATCHED THEN
        INSERT (
            PI_WorkspaceID, PI_WorkspaceName, PI_ID, PI_Name, PI_Description,
            PI_GroupID, PI_RunID, PI_Status, PI_ReturnValueMsj, PI_Trigger,
            PI_TriggerTime, PI_TriggerType, PI_DateInitExecution, PI_DayExecution,
            PI_MonthExecution, PI_MonthNumExecution, PI_YearExecution,
            PI_HourInitExecution, PI_DateEndExecution, PI_HourEndExecution
        )
        VALUES (
            @PI_WorkspaceID, @PI_WorkspaceName, @PI_ID, @PI_Name, @PI_Description,
            @PI_GroupID, @PI_RunID, @PI_Status, @PI_ReturnValueMsj, @PI_Trigger,
            @PI_TriggerTime, @PI_TriggerType,
            TRY_CONVERT(date, NULLIF(@PI_DateInitExecution, '')),
            TRY_CAST(NULLIF(@PI_DayExecution, '') AS INT),
            @PI_MonthExecution,
            TRY_CAST(NULLIF(@PI_MonthNumExecution, '') AS INT),
            TRY_CAST(NULLIF(@PI_YearExecution, '') AS INT),
            @PI_HourInitExecution,
            TRY_CONVERT(date, NULLIF(@PI_DateEndExecution, '')),
            NULLIF(@PI_HourEndExecution, '')
        );
END