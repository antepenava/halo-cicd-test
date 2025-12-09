-- liquibase formatted sql
-- changeset HALODB:1764329115320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_by.sql:null:4abb1c00ec5d3e539f4171d0001bc7f76bb92915:create

create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_by on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
        deleted_by
    );

