-- liquibase formatted sql
-- changeset HALODB:1764329203891 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_delete_log_entity_id.sql:null:64e852a5ec3a72ca58446b6515916c8a74d67dbc:create

create index halodb.idx_mir_clinical_event_info_delete_log_entity_id on
    halodb.mir_clinical_event_info_delete_log (
        entity_id
    );

