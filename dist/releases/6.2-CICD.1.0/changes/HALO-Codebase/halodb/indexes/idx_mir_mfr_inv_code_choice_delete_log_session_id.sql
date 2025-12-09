-- liquibase formatted sql
-- changeset HALODB:1764329211255 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_inv_code_choice_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_inv_code_choice_delete_log_session_id.sql:null:24a01cae1ad8f6e67a7601fc2e065b48ca2cc825:create

create index halodb.idx_mir_mfr_inv_code_choice_delete_log_session_id on
    halodb.mir_mfr_inv_code_choice_delete_log (
        session_id
    );

