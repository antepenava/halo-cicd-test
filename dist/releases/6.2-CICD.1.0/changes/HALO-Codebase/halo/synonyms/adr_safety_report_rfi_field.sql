-- liquibase formatted sql
-- changeset HALO:1764328959708 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_safety_report_rfi_field.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_safety_report_rfi_field.sql:null:e8e3f41a4fcf2145df4d56e1d8ebacf6c56100b0:create

create or replace editionable synonym halo.adr_safety_report_rfi_field for halodb.vw_adr_safety_report_rfi_field;

