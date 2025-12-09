-- liquibase formatted sql
-- changeset HALO:1764328985003 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlt_pref_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlt_pref_term_delete_log.sql:null:f5035e53ffea381d2632c248d73ab2b4e0b399c0:create

create or replace editionable synonym halo.meddra_hlt_pref_term_delete_log for halodb.vw_meddra_hlt_pref_term_delete_log;

