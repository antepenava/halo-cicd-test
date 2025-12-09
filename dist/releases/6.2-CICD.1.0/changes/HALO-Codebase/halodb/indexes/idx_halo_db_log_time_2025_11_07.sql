-- liquibase formatted sql
-- changeset HALODB:1764329163964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_07.sql:null:006a776703e3a7243e1dcee4e7ba79cab4f7d5ec:create

create index halodb.idx_halo_db_log_time_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        log_timestamp
    );

