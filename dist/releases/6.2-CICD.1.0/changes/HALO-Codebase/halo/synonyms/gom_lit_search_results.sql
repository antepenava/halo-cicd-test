-- liquibase formatted sql
-- changeset HALO:1764328971826 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lit_search_results.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lit_search_results.sql:null:d4f01b639b24f93e9ac8f6406edd4a849373977d:create

create or replace editionable synonym halo.gom_lit_search_results for halodb.vw_gom_lit_search_results;

