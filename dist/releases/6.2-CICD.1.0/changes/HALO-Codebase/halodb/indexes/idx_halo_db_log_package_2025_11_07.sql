-- liquibase formatted sql
-- changeset HALODB:1764329155793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_07.sql:null:4d3c5b4b4bdc234c0701b01dc9a51b37d2bbc91d:create

create index halodb.idx_halo_db_log_package_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        package_name
    );

