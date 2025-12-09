-- liquibase formatted sql
-- changeset HALODB:1764329166334 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_21.sql:null:2f989fce4bb334fbb3edef884ec5832284eee4d7:create

create index halodb.idx_halo_db_log_user_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        user_name
    );

