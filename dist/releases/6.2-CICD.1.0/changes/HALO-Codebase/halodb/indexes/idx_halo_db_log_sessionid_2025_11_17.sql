-- liquibase formatted sql
-- changeset HALODB:1764329160421 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_17.sql:null:e5225d8c3a903a11e369de56278c7f70e755b9c4:create

create index halodb.idx_halo_db_log_sessionid_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        session_id
    );

