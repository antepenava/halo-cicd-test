-- liquibase formatted sql
-- changeset HALODB:1764329159409 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_02.sql:null:b66f400af8a88d28d1ada66b8ec9cb5803661f5f:create

create index halodb.idx_halo_db_log_sessionid_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        session_id
    );

