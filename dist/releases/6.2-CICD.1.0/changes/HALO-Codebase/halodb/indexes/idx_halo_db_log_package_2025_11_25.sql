-- liquibase formatted sql
-- changeset HALODB:1764329156902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_25.sql:null:922cf95dbe221ad15a8ce418fcdd523b7264c973:create

create index halodb.idx_halo_db_log_package_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        package_name
    );

