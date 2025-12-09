-- liquibase formatted sql
-- changeset HALODB:1764329159339 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_01.sql:null:5e4af8cdf974a0ebb3eced0cd6846855ff0f8dfc:create

create index halodb.idx_halo_db_log_sessionid_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        session_id
    );

