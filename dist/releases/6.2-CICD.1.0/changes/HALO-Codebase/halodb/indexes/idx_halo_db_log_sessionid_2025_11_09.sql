-- liquibase formatted sql
-- changeset HALODB:1764329159903 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_09.sql:null:22242e6de46616785d126a512e8d94acd00dbd6b:create

create index halodb.idx_halo_db_log_sessionid_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        session_id
    );

