-- liquibase formatted sql
-- changeset HALODB:1764329154530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_18.sql:null:9d8d98cbfe9c03f12b35ae8dfb71a0a34a4b2a52:create

create index halodb.idx_halo_db_log_module_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        module_name
    );

