-- liquibase formatted sql
-- changeset halodb:1764329088117 stripComments:false  logicalFilePath:HALO-Codebase\halodb\comments\halo_db_log_tbl_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/comments/halo_db_log_tbl_2025_11_06.sql:null:f0beb17e9bcda3632747ab9d299a851ff995de2d:create

comment on table halodb.halo_db_log_tbl_2025_11_06 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_11_06.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_11_06.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_11_06.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_11_06.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_06.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_11_06.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_06.user_name is
    'User who executed the package/procedure/function.';

