-- liquibase formatted sql
-- changeset HALODB:1764329151770 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_01.sql:null:b53447462b71e779059c18363752e006ae9c9a0b:create

create index halodb.idx_halo_db_log_level_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        log_level
    );

