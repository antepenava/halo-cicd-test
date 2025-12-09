comment on table halodb.halo_db_log_tbl_2025_11_09 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_11_09.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_11_09.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_11_09.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_11_09.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_09.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_11_09.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_09.user_name is
    'User who executed the package/procedure/function.';


-- sqlcl_snapshot {"hash":"c9d967497fdc9409efb69d21fdaba8278061ca78","type":"COMMENT","name":"halo_db_log_tbl_2025_11_09","schemaName":"halodb","sxml":""}