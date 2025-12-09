-- liquibase formatted sql
-- changeset HALO:1764328993258 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_trend_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_trend_delete_log.sql:null:30ad8bc39375adbf95e93a97bfd12ee507b4a808:create

create or replace editionable synonym halo.mir_trend_delete_log for halodb.vw_mir_trend_delete_log;

