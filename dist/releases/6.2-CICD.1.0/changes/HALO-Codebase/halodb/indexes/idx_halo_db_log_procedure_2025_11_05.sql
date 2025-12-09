-- liquibase formatted sql
-- changeset HALODB:1764329157602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_05.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_05.sql:null:f3e8788b2b6271e06c21b8908eb1951d7c8f1938:create

create index halodb.idx_halo_db_log_procedure_2025_11_05 on
    halodb.halo_db_log_tbl_2025_11_05 (
        procedure_name
    );

