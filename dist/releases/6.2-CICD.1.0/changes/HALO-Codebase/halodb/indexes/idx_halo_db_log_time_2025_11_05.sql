-- liquibase formatted sql
-- changeset HALODB:1764329163854 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_05.sql:null:7a6d54a0ea6b4d315b3fa54fd2a7c5efcb2eaa40:create

create index halodb.idx_halo_db_log_time_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        log_timestamp
    );

