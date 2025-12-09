-- liquibase formatted sql
-- changeset HALO:1764328987450 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_soc_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_soc_term_delete_log.sql:null:ae2e67c9142b8ad787d2652942532e5d4038f168:create

create or replace editionable synonym halo.meddra_soc_term_delete_log for halodb.vw_meddra_soc_term_delete_log;

