-- liquibase formatted sql
-- changeset HALO:1764328971623 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_kpi_data_tasks_org.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_kpi_data_tasks_org.sql:null:5d7c7c57cef52c66dc9fa99d321b83b12b41796f:create

create or replace editionable synonym halo.gom_kpi_data_tasks_org for halodb.vw_gom_kpi_data_tasks_org;

