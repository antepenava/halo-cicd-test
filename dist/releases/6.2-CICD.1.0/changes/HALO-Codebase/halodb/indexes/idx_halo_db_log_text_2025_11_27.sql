-- liquibase formatted sql
-- changeset HALODB:1764329163186 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_27.sql:null:b9b2a168208d984edf2444e23546979f4eddbfc9:create

create index halodb.idx_halo_db_log_text_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        log_text
    );

