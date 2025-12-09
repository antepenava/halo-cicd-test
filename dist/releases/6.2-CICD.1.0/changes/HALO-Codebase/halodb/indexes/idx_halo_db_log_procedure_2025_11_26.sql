-- liquibase formatted sql
-- changeset HALODB:1764329158926 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_26.sql:null:acb61931a6755cc8b1a3bee8b415031e640f80c8:create

create index halodb.idx_halo_db_log_procedure_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        procedure_name
    );

