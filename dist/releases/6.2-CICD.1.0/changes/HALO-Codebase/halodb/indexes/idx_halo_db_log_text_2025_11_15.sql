-- liquibase formatted sql
-- changeset HALODB:1764329162305 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_15.sql:null:d44ec71db89950eb49c8914ff90cf6023d1cfdc8:create

create index halodb.idx_halo_db_log_text_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        log_text
    );

