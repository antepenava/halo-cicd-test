-- liquibase formatted sql
-- changeset HALO:1764328984038 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_signal_producteventlist.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_signal_producteventlist.sql:null:d5673cbe87f39fe0ede7cdb52047ee5668f46b78:create

create or replace editionable synonym halo.mart_signal_producteventlist for halodb.vw_mart_signal_producteventlist;

