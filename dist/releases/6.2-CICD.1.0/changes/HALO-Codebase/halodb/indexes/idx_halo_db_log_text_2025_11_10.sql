-- liquibase formatted sql
-- changeset HALODB:1764329162026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_10.sql:null:7b7279b275ac2e7ad4e8f26f195767bff15ed76a:create

create index halodb.idx_halo_db_log_text_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        log_text
    );

