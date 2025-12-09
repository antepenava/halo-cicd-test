-- liquibase formatted sql
-- changeset HALODB:1764329161844 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_07.sql:null:25b2636850f570ec5a126dfe0943e17b5ea24b96:create

create index halodb.idx_halo_db_log_text_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        log_text
    );

