-- liquibase formatted sql
-- changeset HALODB:1764329158367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_17.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_17.sql:null:85b8c1b449960932781a2292ed1b5cbf1c20ed37:create

create index halodb.idx_halo_db_log_procedure_2025_11_17 on
    halodb.halo_db_log_tbl_2025_11_17 (
        procedure_name
    );

