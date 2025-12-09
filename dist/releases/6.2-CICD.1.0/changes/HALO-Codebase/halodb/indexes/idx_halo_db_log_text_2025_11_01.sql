-- liquibase formatted sql
-- changeset HALODB:1764329161446 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_01.sql:null:3c4272223c7e492e48008fe68f9b177a5ff9839b:create

create index halodb.idx_halo_db_log_text_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        log_text
    );

