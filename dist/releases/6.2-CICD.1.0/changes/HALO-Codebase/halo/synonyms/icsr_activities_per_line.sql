-- liquibase formatted sql
-- changeset HALO:1764328981351 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\icsr_activities_per_line.sql
-- sqlcl_snapshot src/database/halo/synonyms/icsr_activities_per_line.sql:null:f58ceb1a7b733929897a84caebe426ed2c92c26c:create

create or replace editionable synonym halo.icsr_activities_per_line for halodb.vw_icsr_activities_per_line;

