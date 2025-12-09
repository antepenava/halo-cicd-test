-- liquibase formatted sql
-- changeset HALODB:1764329162438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_17.sql:null:7ab058f39600ccc61138d47a36016ad9f6808fa9:create

create index halodb.idx_halo_db_log_text_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        log_text
    );

