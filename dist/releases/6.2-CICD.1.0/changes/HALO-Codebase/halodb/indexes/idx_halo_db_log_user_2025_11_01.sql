-- liquibase formatted sql
-- changeset HALODB:1764329165306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_01.sql:null:58c6c94211cb0809925fad45b7857d476495db5e:create

create index halodb.idx_halo_db_log_user_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        user_name
    );

