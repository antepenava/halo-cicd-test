-- liquibase formatted sql
-- changeset HALODB:1764329165772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_10.sql:null:616c80c9e04c221f243eac232778814919c0ce96:create

create index halodb.idx_halo_db_log_user_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        user_name
    );

