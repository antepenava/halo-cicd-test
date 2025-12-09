-- liquibase formatted sql
-- changeset HALODB:1764329165146 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_10_29.sql:null:ff5cbab71d4047b203458502efdc5f43857cd639:create

create index halodb.idx_halo_db_log_user_2025_10_29 on
    halodb.halo_db_log_tbl_2025_10_29 (
        user_name
    );

