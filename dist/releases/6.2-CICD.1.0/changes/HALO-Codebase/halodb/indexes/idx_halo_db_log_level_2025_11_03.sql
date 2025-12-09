-- liquibase formatted sql
-- changeset HALODB:1764329151882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_11_03.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_11_03.sql:null:912f19b9ddef1a43682e897cae88f99a738ba4a9:create

create index halodb.idx_halo_db_log_level_2025_11_03 on
    halodb.halo_db_log_tbl_2025_11_03 (
        log_level
    );

