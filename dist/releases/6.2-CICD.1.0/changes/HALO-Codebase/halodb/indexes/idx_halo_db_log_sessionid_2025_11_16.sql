-- liquibase formatted sql
-- changeset HALODB:1764329160351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_16.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_16.sql:null:aff6f646691873ad01fc3a5ceb9b9942844b225c:create

create index halodb.idx_halo_db_log_sessionid_2025_11_16 on
    halodb.halo_db_log_tbl_2025_11_16 (
        session_id
    );

