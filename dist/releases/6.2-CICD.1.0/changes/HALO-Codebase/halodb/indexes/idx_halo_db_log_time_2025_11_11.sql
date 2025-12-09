-- liquibase formatted sql
-- changeset HALODB:1764329164189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_11.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_11.sql:null:f593731a3c236cf49cc71cd2e55a7ef6f23c6bbd:create

create index halodb.idx_halo_db_log_time_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        log_timestamp
    );

