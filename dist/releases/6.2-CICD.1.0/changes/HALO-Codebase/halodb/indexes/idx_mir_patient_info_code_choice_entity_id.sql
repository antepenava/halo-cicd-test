-- liquibase formatted sql
-- changeset HALODB:1764329213376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_code_choice_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_code_choice_entity_id.sql:null:462e5ba5b410298c8da056baccf990858a1dfffb:create

create index halodb.idx_mir_patient_info_code_choice_entity_id on
    halodb.mir_patient_info_code_choice (
        entity_id
    );

