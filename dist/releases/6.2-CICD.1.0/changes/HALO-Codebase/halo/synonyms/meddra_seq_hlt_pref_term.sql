-- liquibase formatted sql
-- changeset HALO:1764328986059 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_hlt_pref_term.sql:null:f32b97ca55d322ce7618530412381f4956a08558:create

create or replace editionable synonym halo.meddra_seq_hlt_pref_term for halodb.vw_meddra_seq_hlt_pref_term;

