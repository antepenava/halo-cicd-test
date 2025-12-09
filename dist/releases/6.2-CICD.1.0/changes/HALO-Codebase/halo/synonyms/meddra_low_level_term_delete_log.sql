-- liquibase formatted sql
-- changeset HALO:1764328985299 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_low_level_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_low_level_term_delete_log.sql:null:29c200de661d209e197eec176a5e3aaf3881d17b:create

create or replace editionable synonym halo.meddra_low_level_term_delete_log for halodb.vw_meddra_low_level_term_delete_log;

