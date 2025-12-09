-- liquibase formatted sql
-- changeset HALO:1764328983861 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_dataquery_run.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_dataquery_run.sql:null:34128e18691791273d4fbc8e1ae1b0e87ad335b9:create

create or replace editionable synonym halo.mart_dataquery_run for halodb.vw_mart_dataquery_run;

