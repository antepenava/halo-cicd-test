-- liquibase formatted sql
-- changeset HALO:1764328959499 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_safety_report_field_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_safety_report_field_delete_log.sql:null:a2b28783e410a42e3cd49d056fb8bc6e6a322363:create

create or replace editionable synonym halo.adr_safety_report_field_delete_log for halodb.vw_adr_safety_report_field_delete_log;

