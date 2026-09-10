/* ============ CASO 3: otra tabla, mismo dia (INSERT esperado) ============ */
EXEC dbo.usp_UpsertControlCopyDataTable
    @PI_WorkSpaceID           = 'cc2d4c98-72e7-4139-bffe-e36732ebe95a',
    @PI_WorkSpaceName         = 'Training space Advanced',
    @PI_RunIDOrchestrator     = '1285d343-fbb7-458b-84b1-b0dde7f2f1fa',
    @PI_DateExecution         = '2025-05-09',
    @PI_HourExecution         = '09:14:48',
    @PI_RunIDExecutor         = '7f90d8a9-cfe7-4e53-8d85-c42171579e82',
    @PI_CopyDataActivityRunID = 'ef5e1a83-441a-4c49-a04b-24ddd3980a46',
    @NameTable                = 'PRM_SCORE_CLIENTE',
    @NameLH                   = 'LH_BRONCE_ADVANCED',
    @NameTableLH              = 'cobranza_prm_score_cliente',
    @FrequencyTableType       = 'Carga Diaria',
    @LoadType                 = 'FULL',
    @TypeTableLH              = 'Managed',
    @DataReadKB               = '5104316',
    @DataReadMB               = '5.104',
    @DataWrittenKB            = '2880550',
    @DataWrittenMB            = '2.881',
    @RowsRead                 = '42480',
    @RowsCopied               = '42480',
    @CopyDurationSecond       = '41',
    @Q_InsertCurrentDay       = '1';
 
-- Verificacion 3: vista conjunta -> 2 tablas, AZ_GST_COB_SIGAC con contador 2,
-- PRM_SCORE_CLIENTE con contador 1
SELECT NameTableLH, PI_DateExecution, Q_InsertCurrentDay, DataReadMB, DataWrittenMB,
       RowsRead, RowsCopied, CopyDurationSecond
FROM dbo.control_copydatatable
WHERE NameTableLH IN ('cobranza_az_gst_cob_sigac', 'cobranza_prm_score_cliente')
ORDER BY NameTableLH;
GO