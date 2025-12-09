-- liquibase formatted sql
-- changeset HALODB:1764329156683 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_21.sql:null:ef4dd9a797bf649c1caad69060c0e6db3d6153b2:create

create index halodb.idx_halo_db_log_package_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        package_name
    );

