-- liquibase formatted sql
-- changeset HALODB:1764329154657 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_20.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_20.sql:null:22a1d46839b7d309ca28776c6e561fa6b82bd083:create

create index halodb.idx_halo_db_log_module_2025_11_20 on
    halodb.halo_db_log_tbl_2025_11_20 (
        module_name
    );

