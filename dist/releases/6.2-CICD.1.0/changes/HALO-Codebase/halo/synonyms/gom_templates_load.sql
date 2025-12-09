-- liquibase formatted sql
-- changeset HALO:1764328977918 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_templates_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_templates_load.sql:null:04f0146384d44e0665a6799588d0ade06c8ad225:create

create or replace editionable synonym halo.gom_templates_load for halodb.vw_gom_templates_load;

