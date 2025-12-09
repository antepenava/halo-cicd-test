create or replace force editionable view halodb.vw_mir_mfr_ref_multi_dev_delete_log (
    pk,
    mir_mfr_ref_multi_dev_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_mfr_ref_multi_dev_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_mfr_ref_multi_dev_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"c9d5a67e787bad014a05051056db46087544e670","type":"VIEW","name":"VW_MIR_MFR_REF_MULTI_DEV_DELETE_LOG","schemaName":"HALODB","sxml":""}