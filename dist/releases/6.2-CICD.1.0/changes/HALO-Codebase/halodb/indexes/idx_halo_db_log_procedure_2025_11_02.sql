-- liquibase formatted sql
-- changeset HALODB:1764329157418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_02.sql:null:9e19a2628d7b1c82f092597ea4af81b33ecf0793:create

create index halodb.idx_halo_db_log_procedure_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        procedure_name
    );

