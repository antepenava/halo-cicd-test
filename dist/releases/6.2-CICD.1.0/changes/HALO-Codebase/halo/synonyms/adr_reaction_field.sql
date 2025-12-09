-- liquibase formatted sql
-- changeset HALO:1764328959280 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_reaction_field.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_reaction_field.sql:null:b97d0ddf8577acd4466f8a419d384e3139477659:create

create or replace editionable synonym halo.adr_reaction_field for halodb.vw_adr_reaction_field;

