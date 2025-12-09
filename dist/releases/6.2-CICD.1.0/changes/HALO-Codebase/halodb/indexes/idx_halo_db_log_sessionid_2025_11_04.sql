-- liquibase formatted sql
-- changeset HALODB:1764329159552 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_04.sql:null:1677978b0a34387c5dd5af5e55da1dfccb240eee:create

create index halodb.idx_halo_db_log_sessionid_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        session_id
    );

