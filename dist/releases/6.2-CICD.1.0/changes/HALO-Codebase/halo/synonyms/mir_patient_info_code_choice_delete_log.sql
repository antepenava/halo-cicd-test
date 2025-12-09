-- liquibase formatted sql
-- changeset HALO:1764328991759 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_patient_info_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_patient_info_code_choice_delete_log.sql:null:06eaaff65c3eeab582c364dbe02c3b0f5bcdc3c5:create

create or replace editionable synonym halo.mir_patient_info_code_choice_delete_log for halodb.vw_mir_patient_info_code_choice_delete_log
;

