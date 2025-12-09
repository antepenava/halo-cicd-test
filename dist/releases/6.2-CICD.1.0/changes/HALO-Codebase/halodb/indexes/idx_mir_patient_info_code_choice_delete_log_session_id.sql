-- liquibase formatted sql
-- changeset HALODB:1764329213320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_code_choice_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_code_choice_delete_log_session_id.sql:null:87fd0e810f51006ffb1213f4b9cb76a469b4c175:create

create index halodb.idx_mir_patient_info_code_choice_delete_log_session_id on
    halodb.mir_patient_info_code_choice_delete_log (
        session_id
    );

