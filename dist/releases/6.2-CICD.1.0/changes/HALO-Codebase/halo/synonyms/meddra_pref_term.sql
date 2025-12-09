-- liquibase formatted sql
-- changeset HALO:1764328985370 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_pref_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_pref_term.sql:null:ce91d7bdd9d9c1fb663812174b0f2d47476e1186:create

create or replace editionable synonym halo.meddra_pref_term for halodb.vw_meddra_pref_term;

