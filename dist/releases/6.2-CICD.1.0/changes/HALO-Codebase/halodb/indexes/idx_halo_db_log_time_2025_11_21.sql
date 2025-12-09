-- liquibase formatted sql
-- changeset HALODB:1764329164723 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_21.sql:null:24d02defaea8c8fbb045f5fdad005fc0fdefd9c0:create

create index halodb.idx_halo_db_log_time_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        log_timestamp
    );

