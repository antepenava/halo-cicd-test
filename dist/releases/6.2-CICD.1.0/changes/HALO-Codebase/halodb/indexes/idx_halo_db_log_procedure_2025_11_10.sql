-- liquibase formatted sql
-- changeset HALODB:1764329157946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_10.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_10.sql:null:d218c5a8d2ca4df1fec4f10fc36d63a13b6eaa61:create

create index halodb.idx_halo_db_log_procedure_2025_11_10 on
    halodb.halo_db_log_tbl_2025_11_10 (
        procedure_name
    );

