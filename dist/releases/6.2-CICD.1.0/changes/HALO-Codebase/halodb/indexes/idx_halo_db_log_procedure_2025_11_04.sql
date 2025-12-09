-- liquibase formatted sql
-- changeset HALODB:1764329157543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_04.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_04.sql:null:0e6d73c3fbc8516a9492f3a737a909e0a4782be3:create

create index halodb.idx_halo_db_log_procedure_2025_11_04 on
    halodb.halo_db_log_tbl_2025_11_04 (
        procedure_name
    );

