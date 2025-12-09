-- liquibase formatted sql
-- changeset HALO:1764329000281 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sae_batch_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/sae_batch_delete_log.sql:null:98ff90bce422039ebd13e9385e6cd441598c1a20:create

create or replace editionable synonym halo.sae_batch_delete_log for halodb.vw_sae_batch_delete_log;

