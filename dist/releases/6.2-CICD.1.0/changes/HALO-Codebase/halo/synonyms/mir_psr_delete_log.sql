-- liquibase formatted sql
-- changeset HALO:1764328992124 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_psr_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_psr_delete_log.sql:null:b99ae8f1732103fae9e3390ace8a56be90778e2e:create

create or replace editionable synonym halo.mir_psr_delete_log for halodb.vw_mir_psr_delete_log;

