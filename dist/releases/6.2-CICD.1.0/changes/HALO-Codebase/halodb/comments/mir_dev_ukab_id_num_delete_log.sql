-- liquibase formatted sql
-- changeset halodb:1764246567726 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\mir_dev_ukab_id_num_delete_log.sql
-- sqlcl_snapshot src/database/halodb/comments/mir_dev_ukab_id_num_delete_log.sql:null:45d91bf4a8b20520e0ee6829f0f55d9a4d6ac887:create

comment on column halodb.mir_dev_ukab_id_num_delete_log.deleted_by is
    'The User who deleted the record from the counterpart table.';

comment on column halodb.mir_dev_ukab_id_num_delete_log.deleted_rowid is
    'The ROWID of a record which was deleted in the counterpart table.  Used for ETL.';

comment on column halodb.mir_dev_ukab_id_num_delete_log.deleted_timestamp is
    'The TIMESTAMP of when the record was deleted from the counterpart table.  Used for ETL.';

comment on column halodb.mir_dev_ukab_id_num_delete_log.session_id is
    'The SESSIONID which effected the deletion of the record from the counterpart table.';

