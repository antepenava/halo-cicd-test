-- liquibase formatted sql
-- changeset HALODB:1764329164574 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_18.sql:null:979ab43b593184652b8c3c72720651e0d2b72493:create

create index halodb.idx_halo_db_log_time_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        log_timestamp
    );

