-- liquibase formatted sql
-- changeset HALODB:1764329165828 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_11.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_11.sql:null:055c8ca684ac256a5f55c602c32b87339d70bd0f:create

create index halodb.idx_halo_db_log_user_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        user_name
    );

