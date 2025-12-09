-- liquibase formatted sql
-- changeset HALODB:1764329161316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_10_30.sql:null:29ec346c0b6f6ec52bb0ebfdf21c7db7fdace85e:create

create index halodb.idx_halo_db_log_text_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        log_text
    );

