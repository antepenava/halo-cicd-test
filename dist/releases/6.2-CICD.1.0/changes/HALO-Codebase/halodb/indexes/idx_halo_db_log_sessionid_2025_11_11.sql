-- liquibase formatted sql
-- changeset HALODB:1764329160030 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_11.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_11.sql:null:6faee471f2c2af555c8a14f0365b5af8c2cbbdfe:create

create index halodb.idx_halo_db_log_sessionid_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        session_id
    );

