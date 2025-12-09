-- liquibase formatted sql
-- changeset HALODB:1764329163917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_06.sql:null:b083ec9dc0dcb7b8452be6bad477f639e6f4c397:create

create index halodb.idx_halo_db_log_time_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        log_timestamp
    );

