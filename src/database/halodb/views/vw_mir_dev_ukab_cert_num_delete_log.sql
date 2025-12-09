create or replace force editionable view halodb.vw_mir_dev_ukab_cert_num_delete_log (
    mir_dev_ukab_cert_num_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.mir_dev_ukab_cert_num_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_dev_ukab_cert_num_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"b707ca88321f7327d97c6589d3ea8efada023668","type":"VIEW","name":"VW_MIR_DEV_UKAB_CERT_NUM_DELETE_LOG","schemaName":"HALODB","sxml":""}