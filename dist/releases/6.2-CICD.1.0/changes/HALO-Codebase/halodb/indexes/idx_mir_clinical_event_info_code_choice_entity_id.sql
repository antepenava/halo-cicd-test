-- liquibase formatted sql
-- changeset HALODB:1764329203597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_clinical_event_info_code_choice_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_clinical_event_info_code_choice_entity_id.sql:null:e3fd6aa4c63e497b362cce075612a6268c7dbb85:create

create index halodb.idx_mir_clinical_event_info_code_choice_entity_id on
    halodb.mir_clinical_event_info_code_choice (
        entity_id
    );

