create or replace force editionable view interface_datamart.vw_meddra_pt_gender_specific_delete_log (
    pk,
    meddra_pt_gender_specific_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_pt_gender_specific_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_pt_gender_specific_delete_log src;


-- sqlcl_snapshot {"hash":"97a4f8c5517d247eafd27bc85212a70e07a92b51","type":"VIEW","name":"VW_MEDDRA_PT_GENDER_SPECIFIC_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}