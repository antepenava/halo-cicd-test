-- liquibase formatted sql
-- changeset HALODB:1764329160611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_20.sql:null:6a654ab006675fd48dffd9a72eec1aab7815e88c:create

create index halodb.idx_halo_db_log_sessionid_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        session_id
    );

