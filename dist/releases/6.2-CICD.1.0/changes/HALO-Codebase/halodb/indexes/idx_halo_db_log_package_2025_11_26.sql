-- liquibase formatted sql
-- changeset HALODB:1764329156971 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_26.sql:null:44fa51a4b6635d52522cc7ba904c0589430eac77:create

create index halodb.idx_halo_db_log_package_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        package_name
    );

