-- liquibase formatted sql
-- changeset HALODB:1764329155470 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_02.sql:null:81777abf41b90462d2f7821f9335e6091c32a019:create

create index halodb.idx_halo_db_log_package_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        package_name
    );

