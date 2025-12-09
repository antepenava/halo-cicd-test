-- liquibase formatted sql
-- changeset HALODB:1764329164831 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_time_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_time_2025_11_23.sql:null:0171fc5f2c3555ca6eb193854ae244721ee8f542:create

create index halodb.idx_halo_db_log_time_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        log_timestamp
    );

