-- liquibase formatted sql
-- changeset HALODB:1764329152926 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_22.sql:null:5c0a4249606ee36bd69f867bc293cd23569bca5a:create

create index halodb.idx_halo_db_log_level_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        log_level
    );

