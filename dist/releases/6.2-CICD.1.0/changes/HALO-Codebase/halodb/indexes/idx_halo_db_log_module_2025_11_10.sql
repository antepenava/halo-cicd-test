-- liquibase formatted sql
-- changeset HALODB:1764329154042 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_10.sql:null:b018727840e5314b7eea1cc41c4d8c00623e972a:create

create index halodb.idx_halo_db_log_module_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        module_name
    );

