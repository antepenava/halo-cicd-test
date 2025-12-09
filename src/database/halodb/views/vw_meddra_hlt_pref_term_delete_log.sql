create or replace force editionable view halodb.vw_meddra_hlt_pref_term_delete_log (
    pk,
    meddra_hlt_pref_term_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hlt_pref_term_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_hlt_pref_term_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"e4a110f5ad684d04e0d26678bcc6adfcafb6733b","type":"VIEW","name":"VW_MEDDRA_HLT_PREF_TERM_DELETE_LOG","schemaName":"HALODB","sxml":""}