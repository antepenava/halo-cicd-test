-- liquibase formatted sql
-- changeset HALO:1764328971408 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_kpi_data.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_kpi_data.sql:null:6cf8cb850a3a56a8880b9eb3c8d43b75a19c4ec2:create

create or replace editionable synonym halo.gom_kpi_data for halodb.vw_gom_kpi_data;

