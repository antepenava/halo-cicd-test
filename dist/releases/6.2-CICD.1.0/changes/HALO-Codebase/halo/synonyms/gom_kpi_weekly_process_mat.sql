-- liquibase formatted sql
-- changeset HALO:1764328971688 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_kpi_weekly_process_mat.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_kpi_weekly_process_mat.sql:null:8d5a3ca6c3045f3a3456320185bbb5b3f62dbdb0:create

create or replace editionable synonym halo.gom_kpi_weekly_process_mat for halodb.vw_gom_kpi_weekly_process_mat;

