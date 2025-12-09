-- liquibase formatted sql
-- changeset HALO:1764328963855 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_reports_worksheet_pivot_agg.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_reports_worksheet_pivot_agg.sql:null:00938aa43902128839b4d932efe6ca6d06afc6fd:create

create or replace editionable synonym halo.gom_custom_reports_worksheet_pivot_agg for halodb.vw_gom_custom_reports_worksheet_pivot_agg
;

