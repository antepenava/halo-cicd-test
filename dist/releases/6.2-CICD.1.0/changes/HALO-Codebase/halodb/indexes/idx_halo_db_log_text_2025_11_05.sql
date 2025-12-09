-- liquibase formatted sql
-- changeset HALODB:1764329161715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_05.sql:null:de7c49cc420c4e5c7c767498138e2a063e7b51bd:create

create index halodb.idx_halo_db_log_text_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        log_text
    );

