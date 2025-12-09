-- liquibase formatted sql
-- changeset HALO:1764328971475 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_kpi_data_org.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_kpi_data_org.sql:null:eac912bc2f90fba8d700e1f319a846d8e59ce58c:create

create or replace editionable synonym halo.gom_kpi_data_org for halodb.vw_gom_kpi_data_org;

