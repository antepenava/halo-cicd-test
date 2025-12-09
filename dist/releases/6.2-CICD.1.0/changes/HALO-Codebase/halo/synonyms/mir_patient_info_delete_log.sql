-- liquibase formatted sql
-- changeset HALO:1764328991849 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_patient_info_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_patient_info_delete_log.sql:null:91a34ef412a8547a996a55143ad9da1c1c12a61a:create

create or replace editionable synonym halo.mir_patient_info_delete_log for halodb.vw_mir_patient_info_delete_log;

