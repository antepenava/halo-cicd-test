-- liquibase formatted sql
-- changeset halodb:1764329088171 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\halo_db_log_tbl_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/comments/halo_db_log_tbl_2025_11_07.sql:null:ab3b8d97982ae3a2ff865f34c562e314dd63fc4b:create

comment on table halodb.halo_db_log_tbl_2025_11_07 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_11_07.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_11_07.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_11_07.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_11_07.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_07.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_11_07.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_07.user_name is
    'User who executed the package/procedure/function.';

