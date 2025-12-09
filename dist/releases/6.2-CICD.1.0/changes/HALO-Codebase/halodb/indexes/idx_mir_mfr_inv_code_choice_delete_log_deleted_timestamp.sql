-- liquibase formatted sql
-- changeset HALODB:1764329211150 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_inv_code_choice_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_inv_code_choice_delete_log_deleted_timestamp.sql:null:54da93aa0f75c7579a8a33c493b55f7eb5bb070d:create

create index halodb.idx_mir_mfr_inv_code_choice_delete_log_deleted_timestamp on
    halodb.mir_mfr_inv_code_choice_delete_log (
        deleted_timestamp
    );

