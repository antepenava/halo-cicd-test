-- liquibase formatted sql
-- changeset HALO:1764328990317 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_fsca_delete_log.sql:null:30660713b9c1dcfef84c72463d95091d569232ba:create

create or replace editionable synonym halo.mir_fsca_delete_log for halodb.vw_mir_fsca_delete_log;

