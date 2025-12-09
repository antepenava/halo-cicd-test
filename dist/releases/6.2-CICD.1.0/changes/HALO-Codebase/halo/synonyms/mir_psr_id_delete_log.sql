-- liquibase formatted sql
-- changeset HALO:1764328992259 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_psr_id_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_psr_id_delete_log.sql:null:ef7603b493a48e06f7f366b4cc4d144bc04df8bc:create

create or replace editionable synonym halo.mir_psr_id_delete_log for halodb.vw_mir_psr_id_delete_log;

