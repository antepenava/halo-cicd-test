-- liquibase formatted sql
-- changeset HALODB:1764329158425 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_18.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_18.sql:null:12c609bc4caecbda05b520a51bd39e46b6d8e9a3:create

create index halodb.idx_halo_db_log_procedure_2025_11_18 on
    halodb.halo_db_log_tbl_2025_11_18 (
        procedure_name
    );

