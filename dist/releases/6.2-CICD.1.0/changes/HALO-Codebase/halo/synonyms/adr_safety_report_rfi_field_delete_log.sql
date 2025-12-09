-- liquibase formatted sql
-- changeset HALO:1764328959782 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_safety_report_rfi_field_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_safety_report_rfi_field_delete_log.sql:null:0d29c24683c3a9e167824bc1dea4ea4db5af2a4c:create

create or replace editionable synonym halo.adr_safety_report_rfi_field_delete_log for halodb.vw_adr_safety_report_rfi_field_delete_log
;

