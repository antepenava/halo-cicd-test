-- liquibase formatted sql
-- changeset HALODB:1764329160544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_19.sql:null:66835ce5c648e17426bc0c5a692ef7bb2295731c:create

create index halodb.idx_halo_db_log_sessionid_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        session_id
    );

