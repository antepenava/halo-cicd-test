-- liquibase formatted sql
-- changeset HALODB:1764329161185 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_28.sql:null:548fa1f1b786fd87e33d26765a44db06dffcf788:create

create index halodb.idx_halo_db_log_sessionid_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        session_id
    );

