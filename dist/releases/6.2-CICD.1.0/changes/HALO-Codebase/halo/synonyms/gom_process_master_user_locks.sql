-- liquibase formatted sql
-- changeset HALO:1764328974846 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_user_locks.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_user_locks.sql:null:b74fcafa668c4bf380f26ab466c47c673d19a6b7:create

create or replace editionable synonym halo.gom_process_master_user_locks for halodb.vw_gom_process_master_user_locks;

