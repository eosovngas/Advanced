EXEC dbo.SP_UpsertControlExecutionPipeline
    @PI_WorkspaceID       = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2432',
    @PI_WorkspaceName     = 'Training space Advanced',
    @PI_ID                = 'c935c42f-374b-4ea5-b804-05e82d74099c',
    @PI_Name              = 'INV_CONTROL_INGESTAFULL',
    @PI_Description       = 'Pipeline de test control execution pipeline',
    @PI_GroupID            = 'c935c42f-374b-4ea5-b804-05e82d74099c',
    @PI_RunID              = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2433',
    @PI_Status             = 'Running',
    @PI_ReturnValueMsj      = 'Pipeline execution running',
    @PI_Trigger            = 'trigger-guid-ccc',
    @PI_TriggerTime        = '2026-09-10T09:00:00Z',
    @PI_TriggerType        = 'Manual',
    @PI_DateInitExecution   = '2026-09-10',
    @PI_DayExecution        = '10',
    @PI_MonthExecution      = 'September',
    @PI_MonthNumExecution   = '9',
    @PI_YearExecution       = '2026',
    @PI_HourInitExecution   = '09:00:00';
    -- PI_DateEndExecution 
    --PI_HourEndExecution se omiten a proposito (NULL)

-- Verificacion 2.1: 1 fila, Status='Running', fin en NULL
SELECT PI_RunID, PI_Status, PI_ReturnValueMsj, PI_DateEndExecution, PI_HourEndExecution
FROM dbo.control_execution_pipelines
WHERE PI_RunID = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2433';
GO

-- 2.2 Llamada FAILED: mismo PI_RunID -> debe ACTUALIZAR
EXEC dbo.SP_UpsertControlExecutionPipeline
    @PI_RunID             = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2433',
    @PI_Status             = 'Failed',
    @PI_ReturnValueMsj      = 'Error: timeout al conectar con el origen',
    @PI_DateEndExecution    = '2026-09-10',
    @PI_HourEndExecution    = '09:12:47';

-- Verificacion 2.2: 1 fila, Status='Failed', fin poblado con el error como mensaje
SELECT PI_RunID, PI_Status, PI_ReturnValueMsj, PI_DateEndExecution, PI_HourEndExecution
FROM dbo.control_execution_pipelines
WHERE PI_RunID = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2433';
GO
