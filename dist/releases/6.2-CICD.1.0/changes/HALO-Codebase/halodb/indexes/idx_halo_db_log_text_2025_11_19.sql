-- liquibase formatted sql
-- changeset HALODB:1764329162572 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_19.sql:null:5328b4f203352f35094e4a07030b88b7debad95c:create

create index halodb.idx_halo_db_log_text_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        log_text
    );

