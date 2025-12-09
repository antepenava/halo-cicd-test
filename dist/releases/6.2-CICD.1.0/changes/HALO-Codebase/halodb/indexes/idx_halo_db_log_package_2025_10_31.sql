-- liquibase formatted sql
-- changeset HALODB:1764329155333 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_10_31.sql:null:756e2e1ec4a89d13da5c7da07dc6d74421fd38e4:create

create index halodb.idx_halo_db_log_package_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        package_name
    );

