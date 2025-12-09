-- liquibase formatted sql
-- changeset HALODB:1764329161654 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_04.sql:null:441ae16581927ebefecf23aa874b7398377ef8a9:create

create index halodb.idx_halo_db_log_text_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        log_text
    );

