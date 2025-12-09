-- liquibase formatted sql
-- changeset HALODB:1764329166589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_27.sql:null:ae977089f0977588f70746088ad8fa416c5c19d0:create

create index halodb.idx_halo_db_log_user_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        user_name
    );

