-- liquibase formatted sql
-- changeset HALODB:1764329165355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_02.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_02.sql:null:f263bf9c035f0cd0833a76b4ff79b297bf76ed30:create

create index halodb.idx_halo_db_log_user_2025_11_02 on
    halodb.halo_db_log_tbl_2025_11_02 (
        user_name
    );

