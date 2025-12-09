-- liquibase formatted sql
-- changeset HALODB:1764329160480 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_18.sql:null:de1bef40f73848e573acb506fdb329f8ba4c13c7:create

create index halodb.idx_halo_db_log_sessionid_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        session_id
    );

