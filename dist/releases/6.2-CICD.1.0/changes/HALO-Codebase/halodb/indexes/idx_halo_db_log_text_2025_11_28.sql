-- liquibase formatted sql
-- changeset HALODB:1764329163279 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_28.sql:null:b34fd5c7ce8aa00e0dd53220c6a66307f2490ad8:create

create index halodb.idx_halo_db_log_text_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        log_text
    );

