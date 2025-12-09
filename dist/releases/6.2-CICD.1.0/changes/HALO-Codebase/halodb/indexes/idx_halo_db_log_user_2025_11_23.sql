-- liquibase formatted sql
-- changeset HALODB:1764329166419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_23.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_23.sql:null:b4f733690f97322809c7d020cd91516fba5746bd:create

create index halodb.idx_halo_db_log_user_2025_11_23 on
    halodb.halo_db_log_tbl_2025_11_23 (
        user_name
    );

