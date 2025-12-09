-- liquibase formatted sql
-- changeset HALODB:1764329166291 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_20.sql:null:4e7548ffca6257a6f0a40e1b13d40c82d15a15a7:create

create index halodb.idx_halo_db_log_user_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        user_name
    );

