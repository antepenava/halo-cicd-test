-- liquibase formatted sql
-- changeset HALODB:1764329213170 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_code_choice_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_code_choice_delete_log_deleted_rowid.sql:null:6c9cddb99e419b40e2423efd50c084be1bec9352:create

create index halodb.idx_mir_patient_info_code_choice_delete_log_deleted_rowid on
    halodb.mir_patient_info_code_choice_delete_log (
        deleted_rowid
    );

