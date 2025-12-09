-- liquibase formatted sql
-- changeset HALODB:1764329115443 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_timestamp.sql:null:9813a3757b54af97951d37b8cdbf1fda3e67f775:create

create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_timestamp on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
        deleted_timestamp
    );

