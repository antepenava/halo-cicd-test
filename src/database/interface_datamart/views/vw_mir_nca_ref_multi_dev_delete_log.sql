create or replace force editionable view interface_datamart.vw_mir_nca_ref_multi_dev_delete_log (
    pk,
    mir_nca_ref_multi_dev_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_nca_ref_multi_dev_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_nca_ref_multi_dev_delete_log src;


-- sqlcl_snapshot {"hash":"36748c6db3271492d4f11950192bab592ae190e5","type":"VIEW","name":"VW_MIR_NCA_REF_MULTI_DEV_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}