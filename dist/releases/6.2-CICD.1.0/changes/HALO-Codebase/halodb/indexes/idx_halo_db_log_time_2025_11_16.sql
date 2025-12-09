-- liquibase formatted sql
-- changeset HALODB:1764329164458 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_16.sql:null:9e8b862a2e88130caa0bb7e89c4f7c9e261ecfb6:create

create index halodb.idx_halo_db_log_time_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        log_timestamp
    );

