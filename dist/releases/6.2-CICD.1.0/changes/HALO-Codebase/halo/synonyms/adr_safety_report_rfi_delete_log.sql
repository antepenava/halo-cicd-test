-- liquibase formatted sql
-- changeset HALO:1764328959635 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_safety_report_rfi_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_safety_report_rfi_delete_log.sql:null:e33ac66ee1692488168033aeaa50fff9d1bbfa81:create

create or replace editionable synonym halo.adr_safety_report_rfi_delete_log for halodb.vw_adr_safety_report_rfi_delete_log;

