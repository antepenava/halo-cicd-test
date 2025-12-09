create or replace force editionable view halodb.vw_mir_dev_ukab_id_num_delete_log (
    mir_dev_ukab_id_num_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.mir_dev_ukab_id_num_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_dev_ukab_id_num_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"bd10effa9941389ba2d21dc0064e689d267bc71b","type":"VIEW","name":"VW_MIR_DEV_UKAB_ID_NUM_DELETE_LOG","schemaName":"HALODB","sxml":""}