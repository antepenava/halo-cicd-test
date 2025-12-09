-- liquibase formatted sql
-- changeset HALODB:1764329166541 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_26.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_26.sql:null:4ac91e148c434dfde918a22274b587d33be8897b:create

create index halodb.idx_halo_db_log_user_2025_11_26 on
    halodb.halo_db_log_tbl_2025_11_26 (
        user_name
    );

