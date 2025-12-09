-- liquibase formatted sql
-- changeset halodb:1764329088950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\halo_db_log_tbl_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/comments/halo_db_log_tbl_2025_11_22.sql:null:07718f07a59edf0505362d487a00207c9fa81a03:create

comment on table halodb.halo_db_log_tbl_2025_11_22 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_11_22.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_11_22.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_11_22.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_11_22.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_22.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_11_22.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_22.user_name is
    'User who executed the package/procedure/function.';

