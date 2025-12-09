comment on table halodb.halo_db_log_tbl_2025_11_01 is
    'This is the new unified log table, which contains logging at every level, for HALO';

comment on column halodb.halo_db_log_tbl_2025_11_01.log_level is
    'The level of the information logged.  1=Debug, 2=Info, 3=Warn, 4=Error';

comment on column halodb.halo_db_log_tbl_2025_11_01.log_text is
    'Message or text information logged';

comment on column halodb.halo_db_log_tbl_2025_11_01.log_timestamp is
    'System (Local) Timestamp when row inserted';

comment on column halodb.halo_db_log_tbl_2025_11_01.package_name is
    'The name of the executed package.  NULL if a standalone procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_01.pk is
    'Primary Key, unique integer generated when row is inserted';

comment on column halodb.halo_db_log_tbl_2025_11_01.procedure_name is
    'The name of the executed child procedure/function.';

comment on column halodb.halo_db_log_tbl_2025_11_01.user_name is
    'User who executed the package/procedure/function.';


-- sqlcl_snapshot {"hash":"a4752975432294f7e6dbd07dd350b123bc57147a","type":"COMMENT","name":"halo_db_log_tbl_2025_11_01","schemaName":"halodb","sxml":""}