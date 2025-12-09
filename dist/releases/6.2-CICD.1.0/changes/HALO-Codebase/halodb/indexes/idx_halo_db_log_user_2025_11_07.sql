-- liquibase formatted sql
-- changeset HALODB:1764329165602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_07.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_07.sql:null:2a6e96c7afa68c5ad2cf096c8577d1de7e786f70:create

create index halodb.idx_halo_db_log_user_2025_11_07 on
    halodb.halo_db_log_tbl_2025_11_07 (
        user_name
    );

