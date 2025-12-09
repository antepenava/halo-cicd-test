-- liquibase formatted sql
-- changeset HALODB:1764329156569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_19.sql:null:5419f75513d1a0bd03b23db0559bf4006c13b848:create

create index halodb.idx_halo_db_log_package_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        package_name
    );

