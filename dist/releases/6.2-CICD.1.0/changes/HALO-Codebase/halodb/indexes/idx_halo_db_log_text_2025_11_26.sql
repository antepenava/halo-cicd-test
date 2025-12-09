-- liquibase formatted sql
-- changeset HALODB:1764329163112 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_26.sql:null:f7ec1fb89189857022ee5de7a12e9a9199bf63da:create

create index halodb.idx_halo_db_log_text_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        log_text
    );

