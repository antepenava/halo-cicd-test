-- liquibase formatted sql
-- changeset HALO:1764328983112 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\lk_language_iso2.sql
-- sqlcl_snapshot src/database/halo/synonyms/lk_language_iso2.sql:null:65f30c6ba875f0e631e69a77144dc0f4c6175071:create

create or replace editionable synonym halo.lk_language_iso2 for halodb.vw_lk_language_iso2;

