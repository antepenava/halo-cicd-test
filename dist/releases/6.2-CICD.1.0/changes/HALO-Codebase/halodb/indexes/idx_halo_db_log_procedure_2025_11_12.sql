-- liquibase formatted sql
-- changeset HALODB:1764329158076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_12.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_12.sql:null:4e28762fdcf686142232a27f293113d15123554b:create

create index halodb.idx_halo_db_log_procedure_2025_11_12 on
    halodb.halo_db_log_tbl_2025_11_12 (
        procedure_name
    );

