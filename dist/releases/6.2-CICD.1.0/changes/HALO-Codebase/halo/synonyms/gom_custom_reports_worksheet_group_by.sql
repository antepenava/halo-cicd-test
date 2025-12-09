-- liquibase formatted sql
-- changeset HALO:1764328963717 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_reports_worksheet_group_by.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_reports_worksheet_group_by.sql:null:7f6e1d6b70c68d63b508fff9ee384f3f42fc86e8:create

create or replace editionable synonym halo.gom_custom_reports_worksheet_group_by for halodb.vw_gom_custom_reports_worksheet_group_by;

