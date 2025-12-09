-- liquibase formatted sql
-- changeset HALODB:1764329213220 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_code_choice_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_code_choice_delete_log_deleted_timestamp.sql:null:d0a497bf5adab5c00e2671af4fe8d15137006f51:create

create index halodb.idx_mir_patient_info_code_choice_delete_log_deleted_timestamp on
    halodb.mir_patient_info_code_choice_delete_log (
        deleted_timestamp
    );

