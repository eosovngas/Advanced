/* ============ CASO 1: primera carga del dia (INSERT esperado) ============ */
EXEC dbo.SP_UpsertControlCopyDataTable
    @PI_WorkSpaceID           = 'cc2d4c98-72e7-4139-bffe-e36732ebe95a',
    @PI_WorkSpaceName         = 'Training space Advanced',
    @PI_RunIDOrchestrator     = '1285d343-fbb7-458b-84b1-b0dde7f2f1fa',
    @PI_DateExecution         = '2025-05-09',
    @PI_HourExecution         = '09:14:48',
    @PI_RunIDExecutor         = '7f90d8a9-cfe7-4e53-8d85-c42171579e82',
    @PI_CopyDataActivityRunID = '7a30cee0-5310-46f3-88dd-d22724a6df06',
    @NameTable                = 'AZ_GST_COB_SIGAC',
    @NameLH                   = 'LH_BRONCE_ADVANCED',
    @NameTableLH              = 'cobranza_az_gst_cob_sigac',
    @FrequencyTableType       = 'Carga Diaria',
    @LoadType                 = 'FULL',
    @TypeTableLH              = 'Managed',
    @DataReadKB               = '60336934',
    @DataReadMB               = '60.337',
    @DataWrittenKB            = '42948356',
    @DataWrittenMB            = '42.948',
    @RowsRead                 = '672356',
    @RowsCopied               = '672356',
    @CopyDurationSecond       = '28',
    @Q_InsertCurrentDay       = '1';
 
-- Verificacion 1: 1 fila, Q_InsertCurrentDay = 1
SELECT NameTableLH, PI_DateExecution, PI_HourExecution, DataReadMB, DataWrittenMB,
       RowsRead, RowsCopied, CopyDurationSecond, Q_InsertCurrentDay
FROM dbo.control_copydatatable
WHERE NameTableLH = 'cobranza_az_gst_cob_sigac';
GO