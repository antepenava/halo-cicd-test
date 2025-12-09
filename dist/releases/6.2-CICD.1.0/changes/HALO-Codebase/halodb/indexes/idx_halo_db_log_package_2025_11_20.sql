-- liquibase formatted sql
-- changeset HALODB:1764329156627 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_20.sql:null:de1c2764e4cfb9ecdf8055aeab8e653c98e7e5bd:create

create index halodb.idx_halo_db_log_package_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        package_name
    );

