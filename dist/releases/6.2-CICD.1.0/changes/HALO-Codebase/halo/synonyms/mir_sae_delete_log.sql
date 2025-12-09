-- liquibase formatted sql
-- changeset HALO:1764328992690 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_sae_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_sae_delete_log.sql:null:45ed28f1dffe237b217786ced7f8ad91ee359bcb:create

create or replace editionable synonym halo.mir_sae_delete_log for halodb.vw_mir_sae_delete_log;

