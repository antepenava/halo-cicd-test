-- liquibase formatted sql
-- changeset HALODB:1764329165498 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_05.sql:null:900fd26f47a4f4d338ec5a51222e76571c26b4c9:create

create index halodb.idx_halo_db_log_user_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        user_name
    );

