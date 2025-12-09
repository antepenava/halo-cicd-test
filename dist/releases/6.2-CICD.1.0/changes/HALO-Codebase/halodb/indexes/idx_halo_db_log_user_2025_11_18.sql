-- liquibase formatted sql
-- changeset HALODB:1764329166200 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_18.sql:null:a8ae4e39894289117e46806c25a5d22c95854356:create

create index halodb.idx_halo_db_log_user_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        user_name
    );

