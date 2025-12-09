-- liquibase formatted sql
-- changeset HALODB:1764329158140 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_13.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_13.sql:null:e2cf05e9f4411d5f43e6c4fbab63551752d9b700:create

create index halodb.idx_halo_db_log_procedure_2025_11_13 on
    halodb.halo_db_log_tbl_2025_11_13 (
        procedure_name
    );

