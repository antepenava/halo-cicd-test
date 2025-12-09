-- liquibase formatted sql
-- changeset HALODB:1764329165449 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_04.sql:null:46158c224d66f6f0ab08f22dd28d593ac3cb01a2:create

create index halodb.idx_halo_db_log_user_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        user_name
    );

