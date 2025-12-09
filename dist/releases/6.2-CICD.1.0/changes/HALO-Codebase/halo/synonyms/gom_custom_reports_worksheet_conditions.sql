-- liquibase formatted sql
-- changeset HALO:1764328963649 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_reports_worksheet_conditions.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_reports_worksheet_conditions.sql:null:754803969f013d1e15b658bbfd74641373d25329:create

create or replace editionable synonym halo.gom_custom_reports_worksheet_conditions for halodb.vw_gom_custom_reports_worksheet_conditions
;

