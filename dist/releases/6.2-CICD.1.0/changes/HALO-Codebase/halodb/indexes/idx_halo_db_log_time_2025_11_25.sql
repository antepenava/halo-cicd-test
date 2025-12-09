-- liquibase formatted sql
-- changeset HALODB:1764329164933 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_25.sql:null:fc6698290d1a2306e8d418cf8bd8efa9f7baf1de:create

create index halodb.idx_halo_db_log_time_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        log_timestamp
    );

