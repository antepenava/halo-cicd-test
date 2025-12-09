-- liquibase formatted sql
-- changeset HALODB:1764329160917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_24.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_24.sql:null:9b7389e1ecf7a26cc4884da713c1fae88b379cc9:create

create index halodb.idx_halo_db_log_sessionid_2025_11_24 on
    halodb.halo_db_log_tbl_2025_11_24 (
        session_id
    );

