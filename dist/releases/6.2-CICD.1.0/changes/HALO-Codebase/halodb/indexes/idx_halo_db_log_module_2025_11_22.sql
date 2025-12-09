-- liquibase formatted sql
-- changeset HALODB:1764329154758 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_22.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_22.sql:null:de554166cf21c00485d1535f17fb1140969a563a:create

create index halodb.idx_halo_db_log_module_2025_11_22 on
    halodb.halo_db_log_tbl_2025_11_22 (
        module_name
    );

