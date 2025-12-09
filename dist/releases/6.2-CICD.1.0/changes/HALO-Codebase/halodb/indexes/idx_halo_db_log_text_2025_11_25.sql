-- liquibase formatted sql
-- changeset HALODB:1764329163033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_25.sql:null:528eca8717d9a4868104f22b9a802bd2ed8c1c20:create

create index halodb.idx_halo_db_log_text_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        log_text
    );

