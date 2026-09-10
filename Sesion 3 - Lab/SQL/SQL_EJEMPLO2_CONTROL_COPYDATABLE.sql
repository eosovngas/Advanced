/* ==== CASO 2: mismo dia, misma tabla se vuelve a copiar (UPDATE esperado) ==== */
EXEC dbo.SP_UpsertControlCopyDataTable
    @PI_WorkSpaceID           = 'cc2d4c98-72e7-4139-bffe-e36732ebe95a',
    @PI_WorkSpaceName         = 'Training space Advanced',
    @PI_RunIDOrchestrator     = '1285d343-fbb7-458b-84b1-b0dde7f2f1fa',
    @PI_DateExecution         = '2025-05-09',
    @PI_HourExecution         = '14:02:10',
    @PI_RunIDExecutor         = 'a111b222-c333-4d44-9e55-f66607778888',
    @PI_CopyDataActivityRunID = 'b222c333-d444-4e55-9f66-077788889999',
    @NameTable                = 'AZ_GST_COB_SIGAC',
    @NameLH                   = 'LH_BRONCE_ADVANCED',
    @NameTableLH              = 'cobranza_az_gst_cob_sigac',
    @FrequencyTableType       = 'Carga Diaria',
    @LoadType                 = 'FULL',
    @TypeTableLH              = 'Managed',
    @DataReadKB               = '60340000',
    @DataReadMB               = '60.340',
    @DataWrittenKB            = '42950000',
    @DataWrittenMB            = '42.950',
    @RowsRead                 = '672400',
    @RowsCopied               = '672400',
    @CopyDurationSecond       = '25',
    @Q_InsertCurrentDay       = '1';
 
-- Verificacion 2: sigue siendo 1 sola fila (no un duplicado), con los valores de
-- la SEGUNDA llamada, y Q_InsertCurrentDay ahora en 2
SELECT NameTableLH, PI_DateExecution, PI_HourExecution, PI_CopyDataActivityRunID,
       DataReadMB, CopyDurationSecond, Q_InsertCurrentDay
FROM dbo.bronze_control_copydatatable
WHERE NameTableLH = 'cobranza_az_gst_cob_sigac';
GO