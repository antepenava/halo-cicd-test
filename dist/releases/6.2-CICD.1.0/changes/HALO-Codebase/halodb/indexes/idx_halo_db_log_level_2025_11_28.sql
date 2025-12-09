-- liquibase formatted sql
-- changeset HALODB:1764329153261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_28.sql:null:a2254b9bcdc9d9a003cd3a6ab81dcd5e618b7bd3:create

create index halodb.idx_halo_db_log_level_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        log_level
    );

