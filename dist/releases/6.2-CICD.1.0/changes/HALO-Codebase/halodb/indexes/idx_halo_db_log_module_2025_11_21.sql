-- liquibase formatted sql
-- changeset HALODB:1764329154706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_21.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_21.sql:null:834a80758d38723aa178a7afe54c462127fe828f:create

create index halodb.idx_halo_db_log_module_2025_11_21 on
    halodb.halo_db_log_tbl_2025_11_21 (
        module_name
    );

