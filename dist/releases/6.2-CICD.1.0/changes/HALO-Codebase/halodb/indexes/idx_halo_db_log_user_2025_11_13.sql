-- liquibase formatted sql
-- changeset HALODB:1764329165935 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_13.sql:null:5fcd142751c72ad74e4d82229830b2ed62a39803:create

create index halodb.idx_halo_db_log_user_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        user_name
    );

