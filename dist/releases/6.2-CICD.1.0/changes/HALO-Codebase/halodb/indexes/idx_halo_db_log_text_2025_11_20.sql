-- liquibase formatted sql
-- changeset HALODB:1764329162645 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_20.sql:null:8b67b3fb84177f593d25c3b3379eb8619a3220a0:create

create index halodb.idx_halo_db_log_text_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        log_text
    );

