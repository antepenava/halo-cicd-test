-- liquibase formatted sql
-- changeset HALODB:1764329162123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_12.sql:null:e68a14704c725e86a21eb65ba0fd5201d25648b1:create

create index halodb.idx_halo_db_log_text_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        log_text
    );

