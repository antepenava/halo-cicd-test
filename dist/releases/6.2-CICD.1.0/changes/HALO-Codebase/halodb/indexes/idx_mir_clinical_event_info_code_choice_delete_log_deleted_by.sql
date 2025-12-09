-- liquibase formatted sql
-- changeset HALODB:1764329203281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_code_choice_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_code_choice_delete_log_deleted_by.sql:null:35816e3d9e40d70e8cef863debc0eaa3814d293f:create

create index halodb.idx_mir_clinical_event_info_code_choice_delete_log_deleted_by on
    halodb.mir_clinical_event_info_code_choice_delete_log (
        deleted_by
    );

