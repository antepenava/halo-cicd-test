-- liquibase formatted sql
-- changeset HALODB:1764329165986 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_14.sql:null:70e2b863aa2fa2799feb6d5fb82e8167c125586e:create

create index halodb.idx_halo_db_log_user_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        user_name
    );

