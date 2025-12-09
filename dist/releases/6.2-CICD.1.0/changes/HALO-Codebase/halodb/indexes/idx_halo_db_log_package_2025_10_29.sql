-- liquibase formatted sql
-- changeset HALODB:1764329155187 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_10_29.sql:null:88e641059eebf54c7929800470097734ca791604:create

create index halodb.idx_halo_db_log_package_2025_10_29 on
    halodb.halo_db_log_tbl_2025_10_29 (
        package_name
    );

