-- liquibase formatted sql
-- changeset HALO:1764328963789 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_reports_worksheet_pivot.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_reports_worksheet_pivot.sql:null:f917ba89f31e404d86d78b3bc5cd586fc6d05cd3:create

create or replace editionable synonym halo.gom_custom_reports_worksheet_pivot for halodb.vw_gom_custom_reports_worksheet_pivot;

