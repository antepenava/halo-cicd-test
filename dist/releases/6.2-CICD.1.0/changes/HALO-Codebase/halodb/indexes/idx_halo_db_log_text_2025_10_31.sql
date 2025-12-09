-- liquibase formatted sql
-- changeset HALODB:1764329161378 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_10_31.sql:null:3456558bd8209df283ed20b213768431e152510f:create

create index halodb.idx_halo_db_log_text_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        log_text
    );

