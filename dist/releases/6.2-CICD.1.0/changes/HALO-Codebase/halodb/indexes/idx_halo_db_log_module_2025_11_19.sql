-- liquibase formatted sql
-- changeset HALODB:1764329154594 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_module_2025_11_19.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_module_2025_11_19.sql:null:57f70b8ebf44c429c8b134a3e2f164effc29f95c:create

create index halodb.idx_halo_db_log_module_2025_11_19 on
    halodb.halo_db_log_tbl_2025_11_19 (
        module_name
    );

