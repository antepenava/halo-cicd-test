-- liquibase formatted sql
-- changeset HALO:1764328977430 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_task_completion_kpi_data.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_task_completion_kpi_data.sql:null:f9b364c08ea89977a92858a05a299fd3ae07ac46:create

create or replace editionable synonym halo.gom_task_completion_kpi_data for halodb.vw_gom_task_completion_kpi_data;

