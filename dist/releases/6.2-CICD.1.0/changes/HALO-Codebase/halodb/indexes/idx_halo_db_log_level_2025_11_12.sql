-- liquibase formatted sql
-- changeset HALODB:1764329152394 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_12.sql:null:8b6f5af6d83938591dd43b4a3809543cccf9dcb6:create

create index halodb.idx_halo_db_log_level_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        log_level
    );

