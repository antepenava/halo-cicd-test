-- liquibase formatted sql
-- changeset HALODB:1764329164343 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_14.sql:null:43ca6d9d4c72c4ae31675217460f0feaf491af9c:create

create index halodb.idx_halo_db_log_time_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        log_timestamp
    );

