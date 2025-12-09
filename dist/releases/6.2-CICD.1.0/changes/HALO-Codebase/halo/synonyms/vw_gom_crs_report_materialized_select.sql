-- liquibase formatted sql
-- changeset HALO:1764329002418 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\vw_gom_crs_report_materialized_select.sql
-- sqlcl_snapshot src/database/halo/synonyms/vw_gom_crs_report_materialized_select.sql:null:a6986497cbc1d666d70fc84a87d9c9d6f7f0707c:create

create or replace editionable synonym halo.vw_gom_crs_report_materialized_select for halodb.vw_gom_crs_report_materialized_select;

