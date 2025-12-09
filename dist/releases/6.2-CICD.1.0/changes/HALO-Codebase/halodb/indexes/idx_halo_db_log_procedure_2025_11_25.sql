-- liquibase formatted sql
-- changeset HALODB:1764329158862 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_25.sql:null:36f140b6e55f63c1b951b6e571f9b319d3acac88:create

create index halodb.idx_halo_db_log_procedure_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        procedure_name
    );

