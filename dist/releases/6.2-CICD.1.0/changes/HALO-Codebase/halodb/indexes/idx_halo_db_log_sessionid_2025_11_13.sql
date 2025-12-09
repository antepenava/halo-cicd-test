-- liquibase formatted sql
-- changeset HALODB:1764329160153 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_13.sql:null:3ef53c9aacd25a64f51656db43d3558aa5981f69:create

create index halodb.idx_halo_db_log_sessionid_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        session_id
    );

