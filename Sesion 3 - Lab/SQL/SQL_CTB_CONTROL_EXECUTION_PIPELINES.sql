DROP TABLE IF EXISTS dbo.control_execution_pipelines;
GO

CREATE TABLE dbo.control_execution_pipelines
(
    PI_WorkspaceID          VARCHAR(50)     NULL,   -- ID del workspace desde donde se ejecuta
    PI_WorkspaceName        VARCHAR(200)    NULL,   -- Nombre del workspace
    PI_ID                   VARCHAR(50)     NULL,   -- ID unico de ejecucion
    PI_Name                 VARCHAR(200)    NULL,   -- Nombre del pipeline ejecutado
    PI_Description          VARCHAR(1000)   NULL,   -- Breve descripcion del pipeline ejecutado
    PI_GroupID              VARCHAR(50)     NULL,   -- ID del grupo o contenedor
    PI_RunID                VARCHAR(50)     NULL,   -- ID de la ejecucion
    PI_Status               VARCHAR(50)     NULL,   -- Estado de la ejecucion (Succeeded, Failed, etc.)
    PI_ReturnValueMsj       VARCHAR(4000)   NULL,   -- Mensaje devuelto por la ejecucion segun el estado
    PI_Trigger              VARCHAR(50)     NULL,   -- Tipo de activacion (manual, programado, etc.)
    PI_TriggerTime          VARCHAR(50)     NULL,   -- Hora de activacion del pipeline
    PI_TriggerType          VARCHAR(50)     NULL,   -- Tipo de disparador utilizado
    PI_DateInitExecution    DATE            NULL,   -- Fecha de inicio de ejecucion
    PI_DayExecution         INT             NULL,   -- Dia numerico de ejecucion
    PI_MonthExecution       VARCHAR(20)     NULL,   -- Nombre del mes de ejecucion
    PI_MonthNumExecution    INT             NULL,   -- Numero de mes
    PI_YearExecution        INT             NULL,   -- Anio de ejecucion
    PI_HourInitExecution    VARCHAR(20)     NULL,   -- Hora exacta de inicio (formato HH:mm:ss)
    PI_DateEndExecution     DATE            NULL,   -- Fecha de finalizacion
    PI_HourEndExecution     VARCHAR(20)     NULL    -- Hora exacta de termino (formato HH:mm:ss)
);
GO