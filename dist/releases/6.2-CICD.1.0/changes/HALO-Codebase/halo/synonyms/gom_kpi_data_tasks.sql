-- liquibase formatted sql
-- changeset HALO:1764328971553 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_kpi_data_tasks.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_kpi_data_tasks.sql:null:1d2943a5f1442c2cc0d04b499935949b7b0d4845:create

create or replace editionable synonym halo.gom_kpi_data_tasks for halodb.vw_gom_kpi_data_tasks;

