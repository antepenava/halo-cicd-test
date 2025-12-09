-- liquibase formatted sql
-- changeset HALODB:1764329152342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_11.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_11.sql:null:4ee587584e3e0b7dfc19916aa4d782921843e9fb:create

create index halodb.idx_halo_db_log_level_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        log_level
    );

