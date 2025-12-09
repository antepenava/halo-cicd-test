-- liquibase formatted sql
-- changeset HALODB:1764329164882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_24.sql:null:a6b853f85bd27bc0494a5d43084f55ae9e0f9cf7:create

create index halodb.idx_halo_db_log_time_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        log_timestamp
    );

