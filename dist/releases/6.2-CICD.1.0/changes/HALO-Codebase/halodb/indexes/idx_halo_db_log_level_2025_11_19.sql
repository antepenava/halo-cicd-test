-- liquibase formatted sql
-- changeset HALODB:1764329152756 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_19.sql:null:93d0e4702449de1e1df77f868fa8ab5f63d4b918:create

create index halodb.idx_halo_db_log_level_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        log_level
    );

