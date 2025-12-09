-- liquibase formatted sql
-- changeset HALODB:1764329156847 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_24.sql:null:c652e308a0ce862515df2cce7c8f2de657b1b871:create

create index halodb.idx_halo_db_log_package_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        package_name
    );

