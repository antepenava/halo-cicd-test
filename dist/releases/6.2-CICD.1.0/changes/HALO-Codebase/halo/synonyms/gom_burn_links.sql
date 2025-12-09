-- liquibase formatted sql
-- changeset HALO:1764328962735 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_burn_links.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_burn_links.sql:null:46d532d7a294560df8c8a4d4519b4abe82d59cd9:create

create or replace editionable synonym halo.gom_burn_links for halodb.vw_gom_burn_links;

