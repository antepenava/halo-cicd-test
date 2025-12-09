-- liquibase formatted sql
-- changeset HALODB:1764329161780 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_06.sql:null:db830534789f04c585d8e8e7f1663a7e780f5237:create

create index halodb.idx_halo_db_log_text_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        log_text
    );

