-- liquibase formatted sql
-- changeset HALODB:1764329153556 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_02.sql:null:2ac2faca95acb7c4c3c52ddf26a22ca1cb03dc73:create

create index halodb.idx_halo_db_log_module_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        module_name
    );

