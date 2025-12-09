-- liquibase formatted sql
-- changeset HALODB:1764329213691 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_delete_log_session_id.sql:null:0c9c7dc70f54679c4876aa7e81247d0a11bc6b12:create

create index halodb.idx_mir_patient_info_delete_log_session_id on
    halodb.mir_patient_info_delete_log (
        session_id
    );

