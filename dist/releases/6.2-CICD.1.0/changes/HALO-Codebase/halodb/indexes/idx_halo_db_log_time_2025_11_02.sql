-- liquibase formatted sql
-- changeset HALODB:1764329163641 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_02.sql:null:dc2868daeb3f910937110ea788745f79de196bed:create

create index halodb.idx_halo_db_log_time_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        log_timestamp
    );

