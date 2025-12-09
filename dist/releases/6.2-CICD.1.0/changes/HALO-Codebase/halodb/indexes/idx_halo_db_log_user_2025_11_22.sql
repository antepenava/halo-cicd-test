-- liquibase formatted sql
-- changeset HALODB:1764329166377 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_22.sql:null:7293e432d9e38e25ffac0beb19624e9d4f245d8d:create

create index halodb.idx_halo_db_log_user_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        user_name
    );

