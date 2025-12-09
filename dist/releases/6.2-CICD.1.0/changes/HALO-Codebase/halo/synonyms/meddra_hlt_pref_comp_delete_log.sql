-- liquibase formatted sql
-- changeset HALO:1764328984869 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlt_pref_comp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlt_pref_comp_delete_log.sql:null:3615564b782b958ad7874a94b0873fc4ca261c2b:create

create or replace editionable synonym halo.meddra_hlt_pref_comp_delete_log for halodb.vw_meddra_hlt_pref_comp_delete_log;

