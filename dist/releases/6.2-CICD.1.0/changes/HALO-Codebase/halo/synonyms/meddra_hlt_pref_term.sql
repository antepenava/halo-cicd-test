-- liquibase formatted sql
-- changeset HALO:1764328984937 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlt_pref_term.sql:null:ce939c98bc36e12cb9db364785f563395e118e67:create

create or replace editionable synonym halo.meddra_hlt_pref_term for halodb.vw_meddra_hlt_pref_term;

