create or replace force editionable view interface_datamart.vw_meddra_hlt_pref_term_delete_log (
    pk,
    meddra_hlt_pref_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlt_pref_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_hlt_pref_term_delete_log src;


-- sqlcl_snapshot {"hash":"89aeb44d6546e89de75416227cccebafb18bc6b7","type":"VIEW","name":"VW_MEDDRA_HLT_PREF_TERM_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}