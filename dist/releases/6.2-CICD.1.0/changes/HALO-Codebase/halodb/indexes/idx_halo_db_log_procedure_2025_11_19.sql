-- liquibase formatted sql
-- changeset HALODB:1764329158487 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_19.sql:null:a4c4ab8002df360c119084c82068408be5069d5f:create

create index halodb.idx_halo_db_log_procedure_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        procedure_name
    );

