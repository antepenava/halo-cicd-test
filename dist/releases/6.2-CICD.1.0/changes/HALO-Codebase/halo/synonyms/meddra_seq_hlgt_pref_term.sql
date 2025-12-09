-- liquibase formatted sql
-- changeset HALO:1764328985923 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_hlgt_pref_term.sql:null:dd0c83bcb48dd727b280c40dfb1a78c8a32b3932:create

create or replace editionable synonym halo.meddra_seq_hlgt_pref_term for halodb.vw_meddra_seq_hlgt_pref_term;

