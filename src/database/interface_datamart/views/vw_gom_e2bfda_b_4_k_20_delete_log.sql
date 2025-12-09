create or replace force editionable view interface_datamart.vw_gom_e2bfda_b_4_k_20_delete_log (
    pk,
    gom_e2bfda_b_4_k_20_id,
    session_id,
    master_id,
    revision,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2bfda_b_4_k_20_id,
        src.session_id,
        src.master_id,
        src.revision,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2bfda_b_4_k_20_delete_log src;


-- sqlcl_snapshot {"hash":"5696fb500ccb0bbe56f4afd3a9b72fa2f2ee9595","type":"VIEW","name":"VW_GOM_E2BFDA_B_4_K_20_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}