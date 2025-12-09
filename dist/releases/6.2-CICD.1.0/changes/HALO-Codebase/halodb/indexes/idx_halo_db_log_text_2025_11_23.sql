-- liquibase formatted sql
-- changeset HALODB:1764329162879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_23.sql:null:2c659547d59e68f4db1d1f217d118195d272241c:create

create index halodb.idx_halo_db_log_text_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        log_text
    );

