-- liquibase formatted sql
-- changeset HALODB:1764329159697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_06.sql:null:3d86ce57fb60a8187a8e4d091ffad31b201a784a:create

create index halodb.idx_halo_db_log_sessionid_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        session_id
    );

