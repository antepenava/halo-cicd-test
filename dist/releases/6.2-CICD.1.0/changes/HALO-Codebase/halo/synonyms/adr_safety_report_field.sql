-- liquibase formatted sql
-- changeset HALO:1764328959427 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_safety_report_field.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_safety_report_field.sql:null:e643ba8e7c372405f93f19818f37a1ec46e42b73:create

create or replace editionable synonym halo.adr_safety_report_field for halodb.vw_adr_safety_report_field;

