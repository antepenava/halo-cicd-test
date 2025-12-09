-- liquibase formatted sql
-- changeset HALO:1764328991615 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_patient_info.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_patient_info.sql:null:2f8e338233c717817cf320540c4833d42f1c9020:create

create or replace editionable synonym halo.mir_patient_info for halodb.vw_mir_patient_info;

