-- liquibase formatted sql
-- changeset HALODB:1764329165547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_user_2025_11_06.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_user_2025_11_06.sql:null:0b95801e69c087351cfb54f4e7214f79707b60f6:create

create index halodb.idx_halo_db_log_user_2025_11_06 on
    halodb.halo_db_log_tbl_2025_11_06 (
        user_name
    );

