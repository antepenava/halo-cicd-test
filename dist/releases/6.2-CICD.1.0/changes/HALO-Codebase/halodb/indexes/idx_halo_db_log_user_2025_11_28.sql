-- liquibase formatted sql
-- changeset HALODB:1764329166626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_28.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_28.sql:null:b1c42632c487730a64447e2d77b40fbac4658ab8:create

create index halodb.idx_halo_db_log_user_2025_11_28 on
    halodb.halo_db_log_tbl_2025_11_28 (
        user_name
    );

