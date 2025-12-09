-- liquibase formatted sql
-- changeset HALODB:1764329166100 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_16.sql:null:21dfe710183012e4d4ce0610d4e9564f5a1458e5:create

create index halodb.idx_halo_db_log_user_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        user_name
    );

