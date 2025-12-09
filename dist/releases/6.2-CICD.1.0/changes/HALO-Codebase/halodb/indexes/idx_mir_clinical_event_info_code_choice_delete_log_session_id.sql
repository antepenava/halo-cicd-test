-- liquibase formatted sql
-- changeset HALODB:1764329203537 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_code_choice_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_code_choice_delete_log_session_id.sql:null:16afe539d6f7344d06cb1bc6a8735ab388674041:create

create index halodb.idx_mir_clinical_event_info_code_choice_delete_log_session_id on
    halodb.mir_clinical_event_info_code_choice_delete_log (
        session_id
    );

