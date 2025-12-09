-- liquibase formatted sql
-- changeset HALODB:1764329157479 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_03.sql:null:5b1f0b19bf5e1e7319e51822fd1e197badcc1db6:create

create index halodb.idx_halo_db_log_procedure_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        procedure_name
    );

