-- liquibase formatted sql
-- changeset HALODB:1764329114931 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2bfda_b_4_k_20_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2bfda_b_4_k_20_delete_log_deleted_by.sql:null:c8fa219185825d0b879850e8117bdb0d31db3375:create

create index halodb.idx_gom_e2bfda_b_4_k_20_delete_log_deleted_by on
    halodb.gom_e2bfda_b_4_k_20_delete_log (
        deleted_by
    );

