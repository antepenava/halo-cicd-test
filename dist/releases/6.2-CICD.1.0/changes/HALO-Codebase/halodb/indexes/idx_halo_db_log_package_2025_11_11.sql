-- liquibase formatted sql
-- changeset HALODB:1764329156070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_11.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_11.sql:null:622ad6c56c9893fb44213d96e31f7b570853a8e4:create

create index halodb.idx_halo_db_log_package_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        package_name
    );

