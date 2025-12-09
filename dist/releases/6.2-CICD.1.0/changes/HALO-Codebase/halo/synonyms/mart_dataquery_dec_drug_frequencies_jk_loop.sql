-- liquibase formatted sql
-- changeset HALO:1764328983682 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_dataquery_dec_drug_frequencies_jk_loop.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_dataquery_dec_drug_frequencies_jk_loop.sql:null:e8175eb1d097a66ff3e88d0b4dbe14a1c7cafb80:create

create or replace editionable synonym halo.mart_dataquery_dec_drug_frequencies_jk_loop for halodb.mart_dataquery_dec_drug_frequencies_jk_loop
;

