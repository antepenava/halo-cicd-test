-- liquibase formatted sql
-- changeset HALO:1764329002344 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\trend_batch_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/trend_batch_delete_log.sql:null:0b4ae9a43d92219d39a21646ad700c7d4d5a64a3:create

create or replace editionable synonym halo.trend_batch_delete_log for halodb.vw_trend_batch_delete_log;

