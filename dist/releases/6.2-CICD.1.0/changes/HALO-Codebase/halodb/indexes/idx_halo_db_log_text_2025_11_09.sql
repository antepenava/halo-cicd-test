-- liquibase formatted sql
-- changeset HALODB:1764329161974 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_09.sql:null:cad1a77db61d219ce178040f6cac468547ad0765:create

create index halodb.idx_halo_db_log_text_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        log_text
    );

