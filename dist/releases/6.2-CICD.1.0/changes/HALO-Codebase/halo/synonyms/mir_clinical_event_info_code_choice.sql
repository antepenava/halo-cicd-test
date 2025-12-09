-- liquibase formatted sql
-- changeset HALO:1764328988197 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_clinical_event_info_code_choice.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_clinical_event_info_code_choice.sql:null:8253375092d52e73a0c00f15ebc936fbef1af701:create

create or replace editionable synonym halo.mir_clinical_event_info_code_choice for halodb.vw_mir_clinical_event_info_code_choice;

