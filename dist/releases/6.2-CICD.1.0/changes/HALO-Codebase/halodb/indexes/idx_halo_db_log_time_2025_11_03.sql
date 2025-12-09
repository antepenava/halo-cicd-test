-- liquibase formatted sql
-- changeset HALODB:1764329163714 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_03.sql:null:de743c5c041611dbabf778fbde797dade83c81db:create

create index halodb.idx_halo_db_log_time_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        log_timestamp
    );

