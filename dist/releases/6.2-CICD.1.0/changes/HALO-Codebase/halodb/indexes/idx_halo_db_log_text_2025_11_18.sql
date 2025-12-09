-- liquibase formatted sql
-- changeset HALODB:1764329162500 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_18.sql:null:8ca15ff7608cf017bbb23340d113f18a534be02b:create

create index halodb.idx_halo_db_log_text_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        log_text
    );

