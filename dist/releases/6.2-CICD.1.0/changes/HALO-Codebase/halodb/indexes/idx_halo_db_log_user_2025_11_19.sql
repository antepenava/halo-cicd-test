-- liquibase formatted sql
-- changeset HALODB:1764329166247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_19.sql:null:e765b3a9a15a6af2afa3f6b5b313c72ba390d783:create

create index halodb.idx_halo_db_log_user_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        user_name
    );

