-- liquibase formatted sql
-- changeset HALODB:1764329162370 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_16.sql:null:1879ce02ad8a546eec971d2fce584bbfe203ac16:create

create index halodb.idx_halo_db_log_text_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        log_text
    );

