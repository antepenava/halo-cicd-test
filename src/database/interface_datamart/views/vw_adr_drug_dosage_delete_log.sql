create or replace force editionable view interface_datamart.vw_adr_drug_dosage_delete_log (
    pk,
    adr_drug_dosage_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_4_r_id as adr_drug_dosage_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_4_r_delete_log src;


-- sqlcl_snapshot {"hash":"a4d2a64229f42634180edeee5d1f6c663f2a2d60","type":"VIEW","name":"VW_ADR_DRUG_DOSAGE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}