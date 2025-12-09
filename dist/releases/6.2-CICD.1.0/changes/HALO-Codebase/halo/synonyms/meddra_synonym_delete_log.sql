-- liquibase formatted sql
-- changeset HALO:1764328987593 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_synonym_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_synonym_delete_log.sql:null:449e6c8ee32396398b9c69c2e5b8b38454865bb4:create

create or replace editionable synonym halo.meddra_synonym_delete_log for halodb.vw_meddra_synonym_delete_log;

