-- liquibase formatted sql
-- changeset HALO:1764328972728 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_med_concepts.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_med_concepts.sql:null:cfb8052a0b98492bad4a90978a4cafb875403fe2:create

create or replace editionable synonym halo.gom_med_concepts for halodb.vw_gom_med_concepts;

