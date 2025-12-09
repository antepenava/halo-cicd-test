-- liquibase formatted sql
-- changeset HALO:1764328984500 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_history_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_history_delete_log.sql:null:f6677cc08f4be83c97afcc58b081635481a57cb7:create

create or replace editionable synonym halo.meddra_history_delete_log for halodb.vw_meddra_history_delete_log;

