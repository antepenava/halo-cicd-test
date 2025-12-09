-- liquibase formatted sql
-- changeset halodb:1764246567629 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\mir_dev_ukab_cert_num_delete_log.sql
-- sqlcl_snapshot src/database/halodb/comments/mir_dev_ukab_cert_num_delete_log.sql:null:f6f88e7543027a1c206ac536be6af75f2fa1257b:create

comment on column halodb.mir_dev_ukab_cert_num_delete_log.deleted_by is
    'The User who deleted the record from the counterpart table.';

comment on column halodb.mir_dev_ukab_cert_num_delete_log.deleted_rowid is
    'The ROWID of a record which was deleted in the counterpart table.  Used for ETL.';

comment on column halodb.mir_dev_ukab_cert_num_delete_log.deleted_timestamp is
    'The TIMESTAMP of when the record was deleted from the counterpart table.  Used for ETL.';

comment on column halodb.mir_dev_ukab_cert_num_delete_log.session_id is
    'The SESSIONID which effected the deletion of the record from the counterpart table.';

