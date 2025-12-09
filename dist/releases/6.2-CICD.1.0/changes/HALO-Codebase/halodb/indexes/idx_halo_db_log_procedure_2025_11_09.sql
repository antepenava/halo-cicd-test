-- liquibase formatted sql
-- changeset HALODB:1764329157878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_09.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_09.sql:null:4d26944391750567df0e6e1552836c52346d132a:create

create index halodb.idx_halo_db_log_procedure_2025_11_09 on
    halodb.halo_db_log_tbl_2025_11_09 (
        procedure_name
    );

