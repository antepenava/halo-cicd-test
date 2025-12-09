create or replace force editionable view interface_datamart.vw_adr_drug_delete_log (
    pk,
    adr_drug_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_id as adr_drug_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_delete_log src;


-- sqlcl_snapshot {"hash":"2507e58d249442a5f08864ad735e6824256ed4bb","type":"VIEW","name":"VW_ADR_DRUG_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}