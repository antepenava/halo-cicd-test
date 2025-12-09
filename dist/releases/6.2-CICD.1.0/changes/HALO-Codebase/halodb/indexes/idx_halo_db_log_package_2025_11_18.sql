-- liquibase formatted sql
-- changeset HALODB:1764329156514 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_18.sql:null:db27af683203bb538c24b77d70ec6abee30ba886:create

create index halodb.idx_halo_db_log_package_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        package_name
    );

