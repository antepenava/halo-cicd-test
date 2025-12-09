-- liquibase formatted sql
-- changeset HALODB:1764329157736 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_07.sql:null:644893954f9269434812114c956001bf5ad4dffd:create

create index halodb.idx_halo_db_log_procedure_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        procedure_name
    );

