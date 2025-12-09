-- liquibase formatted sql
-- changeset HALODB:1764329165402 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_03.sql:null:d6bc1d77e4df669da1fbb8790393510f4a31c3c8:create

create index halodb.idx_halo_db_log_user_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        user_name
    );

