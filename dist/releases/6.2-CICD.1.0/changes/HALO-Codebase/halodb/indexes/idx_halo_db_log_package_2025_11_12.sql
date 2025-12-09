-- liquibase formatted sql
-- changeset HALODB:1764329156135 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_12.sql:null:b0ba425cb477a8b445c5f30c9176c9351d722951:create

create index halodb.idx_halo_db_log_package_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        package_name
    );

