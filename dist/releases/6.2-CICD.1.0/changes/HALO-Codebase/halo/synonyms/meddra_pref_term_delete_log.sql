-- liquibase formatted sql
-- changeset HALO:1764328985444 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_pref_term_delete_log.sql:null:64e09c434be2d7917c74bb0b94b5ee457eb60f35:create

create or replace editionable synonym halo.meddra_pref_term_delete_log for halodb.vw_meddra_pref_term_delete_log;

