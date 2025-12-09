-- liquibase formatted sql
-- changeset HALODB:1764329163574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_01.sql:null:fe8631301473f8752f3bb7ed2b5225e8f98ef17f:create

create index halodb.idx_halo_db_log_time_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        log_timestamp
    );

