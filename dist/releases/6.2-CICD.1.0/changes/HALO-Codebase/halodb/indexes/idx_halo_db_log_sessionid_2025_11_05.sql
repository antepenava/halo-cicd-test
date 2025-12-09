-- liquibase formatted sql
-- changeset HALODB:1764329159627 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_05.sql:null:8cfe18585502b96c6373592761273352357a1a23:create

create index halodb.idx_halo_db_log_sessionid_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        session_id
    );

