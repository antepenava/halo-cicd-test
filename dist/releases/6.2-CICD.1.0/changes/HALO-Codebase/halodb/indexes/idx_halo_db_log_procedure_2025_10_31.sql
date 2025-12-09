-- liquibase formatted sql
-- changeset HALODB:1764329157294 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_10_31.sql:null:dfc234326fca42cd1c9189717c6cf02c3785074d:create

create index halodb.idx_halo_db_log_procedure_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        procedure_name
    );

