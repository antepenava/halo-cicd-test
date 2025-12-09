-- liquibase formatted sql
-- changeset HALODB:1764329165715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_09.sql:null:324f037e202f27c611ac950d66dd3629ae6c5300:create

create index halodb.idx_halo_db_log_user_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        user_name
    );

