comment on column halodb.mir_dev_ukab_id_num_delete_log.deleted_by is
    'The User who deleted the record from the counterpart table.';

comment on column halodb.mir_dev_ukab_id_num_delete_log.deleted_rowid is
    'The ROWID of a record which was deleted in the counterpart table.  Used for ETL.';

comment on column halodb.mir_dev_ukab_id_num_delete_log.deleted_timestamp is
    'The TIMESTAMP of when the record was deleted from the counterpart table.  Used for ETL.';

comment on column halodb.mir_dev_ukab_id_num_delete_log.session_id is
    'The SESSIONID which effected the deletion of the record from the counterpart table.';


-- sqlcl_snapshot {"hash":"45d91bf4a8b20520e0ee6829f0f55d9a4d6ac887","type":"COMMENT","name":"mir_dev_ukab_id_num_delete_log","schemaName":"halodb","sxml":""}