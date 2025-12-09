-- liquibase formatted sql
-- changeset HALODB:1764329166041 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_15.sql:null:738bb6b3b57ff30f02aa004e93d4dbfb24ee838a:create

create index halodb.idx_halo_db_log_user_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        user_name
    );

