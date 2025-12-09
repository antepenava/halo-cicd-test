create or replace force editionable view interface_datamart.vw_mir_dev_nb_cert_num_delete_log (
    pk,
    mir_dev_nb_cert_num_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_nb_cert_num_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_dev_nb_cert_num_delete_log src;


-- sqlcl_snapshot {"hash":"8e8ff4f6a1554e93b8c7a1d8dfb1787d31b8fe9d","type":"VIEW","name":"VW_MIR_DEV_NB_CERT_NUM_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}