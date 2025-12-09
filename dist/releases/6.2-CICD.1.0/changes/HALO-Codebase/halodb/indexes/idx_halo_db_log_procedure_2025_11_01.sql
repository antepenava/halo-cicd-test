-- liquibase formatted sql
-- changeset HALODB:1764329157361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_01.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_01.sql:null:99d220b81a34e811d6b25e5c19d0c9e2ca623ddc:create

create index halodb.idx_halo_db_log_procedure_2025_11_01 on
    halodb.halo_db_log_tbl_2025_11_01 (
        procedure_name
    );

