-- liquibase formatted sql
-- changeset HALODB:1764329154224 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_13.sql:null:06cd61fcc6a62f0463813a9ea2e4326eca9efb7e:create

create index halodb.idx_halo_db_log_module_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        module_name
    );

