-- liquibase formatted sql
-- changeset HALODB:1764329166156 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_17.sql:null:f791c743f5f006c639cdfbd2b5f305d01ae2f64a:create

create index halodb.idx_halo_db_log_user_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        user_name
    );

