-- liquibase formatted sql
-- changeset HALO:1764329002278 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\trend_batch.sql
-- sqlcl_snapshot src/database/halo/synonyms/trend_batch.sql:null:274e0c260280fdbaedf31f60a48e369911daac23:create

create or replace editionable synonym halo.trend_batch for halodb.vw_trend_batch;

