-- liquibase formatted sql
-- changeset HALODB:1764329155268 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_10_30.sql:null:c4df7af6e9932e21a3b4a4067b58246abacce19a:create

create index halodb.idx_halo_db_log_package_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        package_name
    );

