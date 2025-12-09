-- liquibase formatted sql
-- changeset HALODB:1764329158547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_procedure_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_procedure_2025_11_20.sql:null:ecabfe5b81e56ea4e092ad4245529d0283545a8d:create

create index halodb.idx_halo_db_log_procedure_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        procedure_name
    );

