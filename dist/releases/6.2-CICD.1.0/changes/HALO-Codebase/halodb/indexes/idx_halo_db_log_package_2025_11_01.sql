-- liquibase formatted sql
-- changeset HALODB:1764329155400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_01.sql:null:5b8dbdd1e024b219cfee8e99b1597bb7f9e08245:create

create index halodb.idx_halo_db_log_package_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        package_name
    );

