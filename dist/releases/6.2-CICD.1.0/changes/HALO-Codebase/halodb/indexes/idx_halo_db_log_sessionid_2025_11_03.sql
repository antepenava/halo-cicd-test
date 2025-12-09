-- liquibase formatted sql
-- changeset HALODB:1764329159477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_03.sql:null:354863c998af7ed7061b6158f6b213c3f13e952c:create

create index halodb.idx_halo_db_log_sessionid_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        session_id
    );

