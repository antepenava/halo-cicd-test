-- liquibase formatted sql
-- changeset HALODB:1764329115384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_rowid.sql:null:2d581003f22d8bee5727dee726f5c680a5a7f3ba:create

create index halodb.idx_gom_e2bfda_b_4_k_20_fda_19_r_delete_log_deleted_rowid on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r_delete_log (
        deleted_rowid
    );

