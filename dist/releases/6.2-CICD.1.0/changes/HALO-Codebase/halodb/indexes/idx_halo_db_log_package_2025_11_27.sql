-- liquibase formatted sql
-- changeset HALODB:1764329157028 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_27.sql:null:7b26cc5fab2372e0164a72c5b9ea6769dcce15d5:create

create index halodb.idx_halo_db_log_package_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        package_name
    );

