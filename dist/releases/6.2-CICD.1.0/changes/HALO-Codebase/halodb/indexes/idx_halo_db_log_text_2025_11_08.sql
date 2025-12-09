-- liquibase formatted sql
-- changeset HALODB:1764329161912 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_08.sql:null:b054dadd86747d0a58d5e001d317a45142a60506:create

create index halodb.idx_halo_db_log_text_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        log_text
    );

