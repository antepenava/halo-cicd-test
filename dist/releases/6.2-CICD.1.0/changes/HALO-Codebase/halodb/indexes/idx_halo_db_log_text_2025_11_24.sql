-- liquibase formatted sql
-- changeset HALODB:1764329162955 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_24.sql:null:1a6acb2dd137f40ffcc0563206fc9ac27b008b71:create

create index halodb.idx_halo_db_log_text_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        log_text
    );

