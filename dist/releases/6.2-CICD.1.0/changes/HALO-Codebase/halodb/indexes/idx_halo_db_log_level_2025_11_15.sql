-- liquibase formatted sql
-- changeset HALODB:1764329152551 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_15.sql:null:4ebf1cbb937434a57052dcadea5524b1233920aa:create

create index halodb.idx_halo_db_log_level_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        log_level
    );

