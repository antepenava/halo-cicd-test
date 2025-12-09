-- liquibase formatted sql
-- changeset HALODB:1764329160982 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_25.sql:null:6cd777a62d44853b0a38b2595f1b23fb85551a56:create

create index halodb.idx_halo_db_log_sessionid_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        session_id
    );

