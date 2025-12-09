-- liquibase formatted sql
-- changeset HALO:1764328988268 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_clinical_event_info_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_clinical_event_info_code_choice_delete_log.sql:null:c9077e27c32cede8f80c9e9431e0953904c28160:create

create or replace editionable synonym halo.mir_clinical_event_info_code_choice_delete_log for halodb.vw_mir_clinical_event_info_code_choice_delete_log
;

