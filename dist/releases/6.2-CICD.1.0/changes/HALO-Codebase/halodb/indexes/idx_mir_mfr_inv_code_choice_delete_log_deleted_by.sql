-- liquibase formatted sql
-- changeset HALODB:1764329211029 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_inv_code_choice_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_inv_code_choice_delete_log_deleted_by.sql:null:1ee69b9693ef0d8da77622006063904f78f937cf:create

create index halodb.idx_mir_mfr_inv_code_choice_delete_log_deleted_by on
    halodb.mir_mfr_inv_code_choice_delete_log (
        deleted_by
    );

