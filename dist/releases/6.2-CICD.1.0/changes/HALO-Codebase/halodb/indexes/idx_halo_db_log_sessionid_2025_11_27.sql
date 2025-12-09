-- liquibase formatted sql
-- changeset HALODB:1764329161114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_27.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_27.sql:null:8a9ef373b7225221844234a1cee8c047a06c3b22:create

create index halodb.idx_halo_db_log_sessionid_2025_11_27 on
    halodb.halo_db_log_tbl_2025_11_27 (
        session_id
    );

