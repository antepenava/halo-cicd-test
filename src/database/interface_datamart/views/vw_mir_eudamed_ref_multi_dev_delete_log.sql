create or replace force editionable view interface_datamart.vw_mir_eudamed_ref_multi_dev_delete_log (
    pk,
    mir_eudamed_ref_multi_dev_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_eudamed_ref_multi_dev_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_eudamed_ref_multi_dev_delete_log src;


-- sqlcl_snapshot {"hash":"c755f08bcdeebb49c7231ebbb3d18b170b52d824","type":"VIEW","name":"VW_MIR_EUDAMED_REF_MULTI_DEV_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}