-- liquibase formatted sql
-- changeset HALODB:1764329164401 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_15.sql:null:8baab232f805af288bbea671d5712daf776fa0ca:create

create index halodb.idx_halo_db_log_time_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        log_timestamp
    );

