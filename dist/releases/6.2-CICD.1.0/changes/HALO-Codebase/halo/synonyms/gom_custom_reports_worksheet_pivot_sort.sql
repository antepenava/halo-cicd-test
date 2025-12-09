-- liquibase formatted sql
-- changeset HALO:1764328963925 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_custom_reports_worksheet_pivot_sort.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_custom_reports_worksheet_pivot_sort.sql:null:acc7b8412ea050134bc97e03c24b981d747f0538:create

create or replace editionable synonym halo.gom_custom_reports_worksheet_pivot_sort for halodb.vw_gom_custom_reports_worksheet_pivot_sort
;

