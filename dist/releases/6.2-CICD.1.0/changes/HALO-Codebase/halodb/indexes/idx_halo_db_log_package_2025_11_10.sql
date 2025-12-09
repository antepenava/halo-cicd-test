-- liquibase formatted sql
-- changeset HALODB:1764329156000 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_package_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_package_2025_11_10.sql:null:33f5d7bd336c037c74140323cf1a818a0b23148c:create

create index halodb.idx_halo_db_log_package_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        package_name
    );

