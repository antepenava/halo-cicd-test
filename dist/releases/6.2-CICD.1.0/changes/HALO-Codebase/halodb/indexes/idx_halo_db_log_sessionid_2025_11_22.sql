-- liquibase formatted sql
-- changeset HALODB:1764329160757 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_22.sql:null:86a1f87a3485f54a29a89cc363c38f2dd11091b6:create

create index halodb.idx_halo_db_log_sessionid_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        session_id
    );

