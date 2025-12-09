-- liquibase formatted sql
-- changeset HALODB:1764329160292 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_15.sql:null:d7abe718af3a14305a6f63018718ad867b9b9d3a:create

create index halodb.idx_halo_db_log_sessionid_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        session_id
    );

