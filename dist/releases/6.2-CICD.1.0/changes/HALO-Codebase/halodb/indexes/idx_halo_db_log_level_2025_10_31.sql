-- liquibase formatted sql
-- changeset HALODB:1764329151710 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_level_2025_10_31.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_level_2025_10_31.sql:null:ad20ec2f691396fde9c3487131fe8c4bf910efb7:create

create index halodb.idx_halo_db_log_level_2025_10_31 on
    halodb.halo_db_log_tbl_2025_10_31 (
        log_level
    );

