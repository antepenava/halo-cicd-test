-- liquibase formatted sql
-- changeset HALO:1764328993168 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_trend.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_trend.sql:null:958a68339c092844e69115b39fec8b936dade5e7:create

create or replace editionable synonym halo.mir_trend for halodb.vw_mir_trend;

