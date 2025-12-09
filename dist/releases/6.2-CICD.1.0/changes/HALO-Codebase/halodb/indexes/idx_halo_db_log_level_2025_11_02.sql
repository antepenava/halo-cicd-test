-- liquibase formatted sql
-- changeset HALODB:1764329151827 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_02.sql:null:1812e67331818cbf80dfc4d64ff60835b4087d9d:create

create index halodb.idx_halo_db_log_level_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        log_level
    );

