-- liquibase formatted sql
-- changeset HALODB:1764329159201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_10_30.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_10_30.sql:null:3934ab1ebd6669d58b588e4a7d8b1e4624da5746:create

create index halodb.idx_halo_db_log_sessionid_2025_10_30 on
    halodb.halo_db_log_tbl_2025_10_30 (
        session_id
    );

