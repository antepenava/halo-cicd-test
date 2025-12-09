-- liquibase formatted sql
-- changeset halodb:1764329088424 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\halo_db_log_tbl_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/comments/halo_db_log_tbl_2025_11_12.sql:null:7445e5daa6942561c0487b91204f7e331f6d0d64:create

comment on table halodb.halo_db_log_tbl_2025_11_12 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_11_12.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_11_12.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_11_12.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_11_12.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_12.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_11_12.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_12.user_name is
    'User who executed the package/procedure/function.';

