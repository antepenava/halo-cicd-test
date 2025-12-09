-- liquibase formatted sql
-- changeset halodb:1764329087788 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\halo_db_log_tbl_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/comments/halo_db_log_tbl_2025_10_31.sql:null:205ba1bc9c428a13e567876f8c78e9bbed1c2e3d:create

comment on table halodb.halo_db_log_tbl_2025_10_31 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_10_31.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_10_31.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_10_31.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_10_31.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_10_31.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_10_31.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_10_31.user_name is
    'User who executed the package/procedure/function.';

