-- liquibase formatted sql
-- changeset HALODB:1764329164134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_10.sql:null:20128a491406bc7c22eb5bc537b3ad5c02275e99:create

create index halodb.idx_halo_db_log_time_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        log_timestamp
    );

