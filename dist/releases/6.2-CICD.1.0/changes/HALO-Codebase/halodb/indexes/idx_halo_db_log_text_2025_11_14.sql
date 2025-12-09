-- liquibase formatted sql
-- changeset HALODB:1764329162241 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_14.sql:null:a438f1f994074118c4ac7fd25b811df5c203a718:create

create index halodb.idx_halo_db_log_text_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        log_text
    );

