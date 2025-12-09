-- liquibase formatted sql
-- changeset HALODB:1764329162723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_21.sql:null:5005da4d02dfef64bea376c574cab1f110be11dd:create

create index halodb.idx_halo_db_log_text_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        log_text
    );

