-- liquibase formatted sql
-- changeset HALODB:1764329165662 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_08.sql:null:fca068ae8c0490a3a7a95a2520c0ba94d0b5dafc:create

create index halodb.idx_halo_db_log_user_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        user_name
    );

