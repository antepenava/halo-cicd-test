-- liquibase formatted sql
-- changeset HALODB:1764329213273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_patient_info_code_choice_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_patient_info_code_choice_delete_log_entity_id.sql:null:70df2845f66e586d4e4f116eb5372c1a3e608211:create

create index halodb.idx_mir_patient_info_code_choice_delete_log_entity_id on
    halodb.mir_patient_info_code_choice_delete_log (
        entity_id
    );

