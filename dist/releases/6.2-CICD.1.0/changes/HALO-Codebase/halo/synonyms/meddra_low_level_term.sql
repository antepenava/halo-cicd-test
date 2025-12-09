-- liquibase formatted sql
-- changeset HALO:1764328985222 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_low_level_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_low_level_term.sql:null:e918c3531f994466be4b5d3eccb266b5e54f6e40:create

create or replace editionable synonym halo.meddra_low_level_term for halodb.vw_meddra_low_level_term;

