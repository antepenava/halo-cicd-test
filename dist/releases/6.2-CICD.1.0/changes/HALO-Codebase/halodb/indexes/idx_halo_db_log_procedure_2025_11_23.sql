-- liquibase formatted sql
-- changeset HALODB:1764329158739 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_23.sql:null:54c3531263d4d74e7f3babed3bfbac83f67e2d81:create

create index halodb.idx_halo_db_log_procedure_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        procedure_name
    );

