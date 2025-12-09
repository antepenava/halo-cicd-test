-- liquibase formatted sql
-- changeset HALODB:1764329161053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_26.sql:null:f1c719b35e4d3de721e9b2a4c4065e4ed15afb85:create

create index halodb.idx_halo_db_log_sessionid_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        session_id
    );

