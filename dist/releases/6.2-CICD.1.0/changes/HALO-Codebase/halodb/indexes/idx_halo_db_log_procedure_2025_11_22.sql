-- liquibase formatted sql
-- changeset HALODB:1764329158673 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_22.sql:null:d4284cff0730d838091fb33ea3463bec2f7f3348:create

create index halodb.idx_halo_db_log_procedure_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        procedure_name
    );

