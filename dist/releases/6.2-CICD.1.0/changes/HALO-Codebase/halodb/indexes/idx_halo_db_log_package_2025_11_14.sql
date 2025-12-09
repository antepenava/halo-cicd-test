-- liquibase formatted sql
-- changeset HALODB:1764329156265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_14.sql:null:d402f9c01d3161f9b8936fa9618e702746fb2b27:create

create index halodb.idx_halo_db_log_package_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        package_name
    );

