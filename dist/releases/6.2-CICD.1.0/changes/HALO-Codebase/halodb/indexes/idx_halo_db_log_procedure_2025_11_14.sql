-- liquibase formatted sql
-- changeset HALODB:1764329158189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_14.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_14.sql:null:27b6cf26b537d306920e3097cc6cbe205e2e37b3:create

create index halodb.idx_halo_db_log_procedure_2025_11_14 on
    halodb.halo_db_log_tbl_2025_11_14 (
        procedure_name
    );

