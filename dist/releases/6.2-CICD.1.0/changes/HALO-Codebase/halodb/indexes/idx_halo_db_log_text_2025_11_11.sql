-- liquibase formatted sql
-- changeset HALODB:1764329162072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_db_log_text_2025_11_11.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_db_log_text_2025_11_11.sql:null:3804da267f100b4db1f80dc76c74a5cc5e8c1102:create

create index halodb.idx_halo_db_log_text_2025_11_11 on
    halodb.halo_db_log_tbl_2025_11_11 (
        log_text
    );

