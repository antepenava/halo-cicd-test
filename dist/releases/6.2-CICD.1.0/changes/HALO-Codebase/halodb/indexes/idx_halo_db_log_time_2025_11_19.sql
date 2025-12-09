-- liquibase formatted sql
-- changeset HALODB:1764329164621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_19.sql:null:401fad26cdeae291c3e0783ee5f2926da08fb313:create

create index halodb.idx_halo_db_log_time_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        log_timestamp
    );

