-- liquibase formatted sql
-- changeset HALODB:1764329152980 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_23.sql:null:e95319e4c78c14f518006e2acddbcec663bb9b08:create

create index halodb.idx_halo_db_log_level_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        log_level
    );

