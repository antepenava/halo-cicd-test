-- liquibase formatted sql
-- changeset HALODB:1764329159972 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_10.sql:null:1712c63dbd35552c451d3f8f51428414df2dbb44:create

create index halodb.idx_halo_db_log_sessionid_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        session_id
    );

