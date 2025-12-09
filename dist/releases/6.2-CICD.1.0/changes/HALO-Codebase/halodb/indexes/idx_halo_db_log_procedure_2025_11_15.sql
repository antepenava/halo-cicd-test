-- liquibase formatted sql
-- changeset HALODB:1764329158244 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_15.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_15.sql:null:eab91d1985a7435eb137404109ed4fa6e2de58bb:create

create index halodb.idx_halo_db_log_procedure_2025_11_15 on
    halodb.halo_db_log_tbl_2025_11_15 (
        procedure_name
    );

