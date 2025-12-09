-- liquibase formatted sql
-- changeset HALODB:1764329155665 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_05.sql:null:01291dc85cdca9b0b8e155aca5de2226d811f3e7:create

create index halodb.idx_halo_db_log_package_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        package_name
    );

