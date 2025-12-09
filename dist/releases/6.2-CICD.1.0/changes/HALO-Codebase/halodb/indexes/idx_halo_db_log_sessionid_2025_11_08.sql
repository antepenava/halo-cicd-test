-- liquibase formatted sql
-- changeset HALODB:1764329159829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_sessionid_2025_11_08.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_sessionid_2025_11_08.sql:null:a7edfee209e1405848b46c85c2cfc4f9ad5c6585:create

create index halodb.idx_halo_db_log_sessionid_2025_11_08 on
    halodb.halo_db_log_tbl_2025_11_08 (
        session_id
    );

