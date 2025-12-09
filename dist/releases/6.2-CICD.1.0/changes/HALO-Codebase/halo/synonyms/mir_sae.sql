-- liquibase formatted sql
-- changeset HALO:1764328992621 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_sae.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_sae.sql:null:d3768b298866533ee8e5c8f989a7bfb9ce003db9:create

create or replace editionable synonym halo.mir_sae for halodb.vw_mir_sae;

