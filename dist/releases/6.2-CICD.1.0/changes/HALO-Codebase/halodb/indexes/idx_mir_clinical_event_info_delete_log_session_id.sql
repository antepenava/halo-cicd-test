-- liquibase formatted sql
-- changeset HALODB:1764329203951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_delete_log_session_id.sql:null:07a6432a4adcf02786b462e2be9240a583848014:create

create index halodb.idx_mir_clinical_event_info_delete_log_session_id on
    halodb.mir_clinical_event_info_delete_log (
        session_id
    );

