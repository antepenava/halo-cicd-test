-- liquibase formatted sql
-- changeset HALODB:1764329160848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_23.sql:null:ae523386df55f59cf18033516971d2e456e547af:create

create index halodb.idx_halo_db_log_sessionid_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        session_id
    );

