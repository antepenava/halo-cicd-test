-- liquibase formatted sql
-- changeset HALODB:1764329160093 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_12.sql:null:e2b23f0066ea71d3cba6c44a0008ca367ab76955:create

create index halodb.idx_halo_db_log_sessionid_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        session_id
    );

