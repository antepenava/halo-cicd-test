-- liquibase formatted sql
-- changeset HALO:1764328993086 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_similar_incidents_period_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_similar_incidents_period_delete_log.sql:null:d8f42288f1012d17265ecb6e1e65f4ccd9118473:create

create or replace editionable synonym halo.mir_similar_incidents_period_delete_log for halodb.vw_mir_similar_incidents_period_delete_log
;

