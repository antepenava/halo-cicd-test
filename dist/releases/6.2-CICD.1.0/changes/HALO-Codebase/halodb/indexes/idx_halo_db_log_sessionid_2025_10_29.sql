-- liquibase formatted sql
-- changeset HALODB:1764329159135 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_10_29.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_10_29.sql:null:7b53866066ff5a6bb3aad7c23ad89dfef9ba856d:create

create index halodb.idx_halo_db_log_sessionid_2025_10_29 on
    halodb.halo_db_log_tbl_2025_10_29 (
        session_id
    );

