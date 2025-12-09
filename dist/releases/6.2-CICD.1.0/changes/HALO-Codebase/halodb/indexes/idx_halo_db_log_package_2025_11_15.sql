-- liquibase formatted sql
-- changeset HALODB:1764329156332 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_15.sql:null:c7ca3f610f329fe9d75a05ee4d7e471a7a32bf19:create

create index halodb.idx_halo_db_log_package_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        package_name
    );

