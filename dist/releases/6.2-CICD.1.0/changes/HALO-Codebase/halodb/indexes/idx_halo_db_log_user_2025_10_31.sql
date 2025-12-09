-- liquibase formatted sql
-- changeset HALODB:1764329165257 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_10_31.sql:null:4a343b8e1d99c7c5b406cfe311e1bd13a9a6a173:create

create index halodb.idx_halo_db_log_user_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        user_name
    );

