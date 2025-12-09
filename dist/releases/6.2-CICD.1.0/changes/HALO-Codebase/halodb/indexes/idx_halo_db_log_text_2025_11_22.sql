-- liquibase formatted sql
-- changeset HALODB:1764329162802 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_22.sql:null:847ee49513faee7e0eca3c0fb1456f7a513bbda2:create

create index halodb.idx_halo_db_log_text_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        log_text
    );

