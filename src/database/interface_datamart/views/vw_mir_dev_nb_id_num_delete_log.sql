create or replace force editionable view interface_datamart.vw_mir_dev_nb_id_num_delete_log (
    pk,
    mir_dev_nb_id_num_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_nb_id_num_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_dev_nb_id_num_delete_log src;


-- sqlcl_snapshot {"hash":"d8c386f6650506e063c327e9b2429e0480d0d1f9","type":"VIEW","name":"VW_MIR_DEV_NB_ID_NUM_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}