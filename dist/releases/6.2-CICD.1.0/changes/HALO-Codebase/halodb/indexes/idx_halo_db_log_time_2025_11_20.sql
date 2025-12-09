-- liquibase formatted sql
-- changeset HALODB:1764329164676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_20.sql:null:841f1a38b68cf47f0b85530615938001b96e6c80:create

create index halodb.idx_halo_db_log_time_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        log_timestamp
    );

