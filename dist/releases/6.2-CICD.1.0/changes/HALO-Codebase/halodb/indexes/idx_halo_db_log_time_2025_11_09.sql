-- liquibase formatted sql
-- changeset HALODB:1764329164079 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_09.sql:null:1f73eee2588c24aaaf0b54e22710c9fefd5ae210:create

create index halodb.idx_halo_db_log_time_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        log_timestamp
    );

