-- liquibase formatted sql
-- changeset HALO:1764328984740 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlgt_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlgt_pref_term_delete_log.sql:null:74468ed60212ca2ed3375b51334f6a3ba7759b11:create

create or replace editionable synonym halo.meddra_hlgt_pref_term_delete_log for halodb.vw_meddra_hlgt_pref_term_delete_log;

