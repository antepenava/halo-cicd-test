-- liquibase formatted sql
-- changeset HALODB:1764329162177 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_13.sql:null:553a499aaa2d4ac1c88f1fbc7963b995bb172adc:create

create index halodb.idx_halo_db_log_text_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        log_text
    );

