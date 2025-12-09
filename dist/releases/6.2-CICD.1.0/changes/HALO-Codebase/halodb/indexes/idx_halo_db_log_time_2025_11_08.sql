-- liquibase formatted sql
-- changeset HALODB:1764329164022 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_08.sql:null:fb19dddb6b245245cd909a38d8616faaa1d13d89:create

create index halodb.idx_halo_db_log_time_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        log_timestamp
    );

