-- liquibase formatted sql
-- changeset HALODB:1764329203477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_code_choice_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_code_choice_delete_log_entity_id.sql:null:00c845512742a1c68887be4e38d0650ce92d8738:create

create index halodb.idx_mir_clinical_event_info_code_choice_delete_log_entity_id on
    halodb.mir_clinical_event_info_code_choice_delete_log (
        entity_id
    );

