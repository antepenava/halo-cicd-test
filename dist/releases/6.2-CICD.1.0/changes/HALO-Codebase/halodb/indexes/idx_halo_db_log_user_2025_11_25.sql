-- liquibase formatted sql
-- changeset HALODB:1764329166499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_25.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_25.sql:null:1b7ce590d5d28d6f6eb88196afb169907862c434:create

create index halodb.idx_halo_db_log_user_2025_11_25 on
    halodb.halo_db_log_tbl_2025_11_25 (
        user_name
    );

