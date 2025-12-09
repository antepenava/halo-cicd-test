-- liquibase formatted sql
-- changeset HALODB:1764329161516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_02.sql:null:e02869b842a9e05bc6525a3e238437f295d5570e:create

create index halodb.idx_halo_db_log_text_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        log_text
    );

