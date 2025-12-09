-- liquibase formatted sql
-- changeset HALODB:1764329160686 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_21.sql:null:dccb8d24371844815c7c2f8f14490ec8d3d2e9ea:create

create index halodb.idx_halo_db_log_sessionid_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        session_id
    );

