-- liquibase formatted sql
-- changeset HALODB:1764329164518 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_17.sql:null:3d2c8cc9043b1321fef43455396f3938cd346a40:create

create index halodb.idx_halo_db_log_time_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        log_timestamp
    );

