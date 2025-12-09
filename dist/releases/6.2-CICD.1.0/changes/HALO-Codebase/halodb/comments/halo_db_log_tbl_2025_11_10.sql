-- liquibase formatted sql
-- changeset halodb:1764329088316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\halo_db_log_tbl_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/comments/halo_db_log_tbl_2025_11_10.sql:null:ff5422ad2a81345faff2270f9af70a858de77e00:create

comment on table halodb.halo_db_log_tbl_2025_11_10 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_11_10.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_11_10.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_11_10.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_11_10.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_10.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_11_10.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_10.user_name is
    'User who executed the package/procedure/function.';

