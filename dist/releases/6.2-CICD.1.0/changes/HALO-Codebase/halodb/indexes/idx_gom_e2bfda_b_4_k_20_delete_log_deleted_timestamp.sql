-- liquibase formatted sql
-- changeset HALODB:1764329115053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_delete_log_deleted_timestamp.sql:null:2f311ec39118ee389fe63390e6e5caadd23ec59a:create

create index halodb.idx_gom_e2bfda_b_4_k_20_delete_log_deleted_timestamp on
    halodb.gom_e2bfda_b_4_k_20_delete_log (
        deleted_timestamp
    );

