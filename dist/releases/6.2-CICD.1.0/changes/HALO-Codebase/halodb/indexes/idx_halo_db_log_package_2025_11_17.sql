-- liquibase formatted sql
-- changeset HALODB:1764329156459 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_17.sql:null:28020bc7a89ffa3664d34b494a856d3c9b4f33bb:create

create index halodb.idx_halo_db_log_package_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        package_name
    );

