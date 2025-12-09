-- liquibase formatted sql
-- changeset HALODB:1764329160225 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_14.sql:null:32a25e866e3c3941d39dc65241808c2f9c6babba:create

create index halodb.idx_halo_db_log_sessionid_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        session_id
    );

