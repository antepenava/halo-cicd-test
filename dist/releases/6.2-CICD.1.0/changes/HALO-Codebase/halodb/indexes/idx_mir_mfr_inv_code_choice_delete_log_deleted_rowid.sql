-- liquibase formatted sql
-- changeset HALODB:1764329211080 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_inv_code_choice_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_inv_code_choice_delete_log_deleted_rowid.sql:null:baa9323fd5b64f237e4491805830fdca85b725aa:create

create index halodb.idx_mir_mfr_inv_code_choice_delete_log_deleted_rowid on
    halodb.mir_mfr_inv_code_choice_delete_log (
        deleted_rowid
    );

