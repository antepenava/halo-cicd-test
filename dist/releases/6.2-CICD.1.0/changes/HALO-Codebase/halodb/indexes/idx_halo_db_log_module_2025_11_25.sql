-- liquibase formatted sql
-- changeset HALODB:1764329154935 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_25.sql:null:379f9188e8dbf470eed2388061e796658d2a3542:create

create index halodb.idx_halo_db_log_module_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        module_name
    );

