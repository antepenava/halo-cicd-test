-- liquibase formatted sql
-- changeset HALODB:1764329159764 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_07.sql:null:355e957bd5d8c65b252f703b5d48d0a9f38a1ebd:create

create index halodb.idx_halo_db_log_sessionid_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        session_id
    );

