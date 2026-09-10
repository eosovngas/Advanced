EXEC dbo.SP_UpsertControlExecutionPipeline
    @PI_WorkspaceID       = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2432',
    @PI_WorkspaceName     = 'Training space Advanced',
    @PI_ID                = 'c935c42f-374b-4ea5-b804-05e82d74099c',
    @PI_Name              = 'INV_CONTROL_INGESTAFULL',
    @PI_Description       = 'Pipeline de test control execution pipeline',
    @PI_GroupID            = 'c935c42f-374b-4ea5-b804-05e82d74099c',
    @PI_RunID              = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2432',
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

    -- Verificacion 1.1: debe haber 1 fila, Status='Running'
SELECT PI_RunID, PI_Status, PI_ReturnValueMsj, PI_DateInitExecution,
       PI_HourInitExecution, PI_DateEndExecution, PI_HourEndExecution
FROM dbo.control_execution_pipelines
WHERE PI_RunID = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2432';
GO

-- 1.2 Llamada SUCCESS: mismo PI_RunID, la fila ya existe -> debe ACTUALIZAR
--     Esperado: PI_Status = 'Succeeded', fin poblado, resto de columnas sin cambio
EXEC dbo.SP_UpsertControlExecutionPipeline
    @PI_RunID             = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2432',
    @PI_Status             = 'Succeeded',
    @PI_ReturnValueMsj      = 'Pipeline finalizado correctamente',
    @PI_DateEndExecution    = '2026-09-10',
    @PI_HourEndExecution    = '09:05:32';

-- Verificacion 1.2: debe seguir siendo 1 sola fila (no un duplicado),
-- Status='Succeeded', fin poblado, y PI_Name/PI_WorkspaceName/etc. intactos
SELECT PI_RunID, PI_Name, PI_Status, PI_ReturnValueMsj, PI_DateInitExecution,
       PI_HourInitExecution, PI_DateEndExecution, PI_HourEndExecution
FROM dbo.control_execution_pipelines
WHERE PI_RunID = 'e71677ad-6fc7-4cc3-9d3c-207f30fe2432';
GO