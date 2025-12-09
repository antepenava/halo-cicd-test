-- liquibase formatted sql
-- changeset HALO:1764328963576 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_reports_worksheet_computation.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_reports_worksheet_computation.sql:null:7e0e5273b44d83ac275552211d44c5107f33065c:create

create or replace editionable synonym halo.gom_custom_reports_worksheet_computation for halodb.vw_gom_custom_reports_worksheet_computation
;

