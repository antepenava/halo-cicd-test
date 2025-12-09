-- liquibase formatted sql
-- changeset HALO:1764328991685 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_patient_info_code_choice.sql:null:1fc12ccc60093584996d73ca670ea700ddacb69d:create

create or replace editionable synonym halo.mir_patient_info_code_choice for halodb.vw_mir_patient_info_code_choice;

