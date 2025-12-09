create or replace force editionable view interface_datamart.vw_adr_drug_indication_delete_log (
    pk,
    adr_drug_indication_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_7_r_id as adr_drug_indication_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_7_r_delete_log src;


-- sqlcl_snapshot {"hash":"bcbaf5cb3400eb84208516ab408ef2fc91ba57da","type":"VIEW","name":"VW_ADR_DRUG_INDICATION_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}