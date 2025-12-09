-- liquibase formatted sql
-- changeset HALODB:1764329163779 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_04.sql:null:f80a21b4993e2325970edfa92812e51ac3b9f515:create

create index halodb.idx_halo_db_log_time_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        log_timestamp
    );

