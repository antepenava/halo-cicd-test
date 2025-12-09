-- liquibase formatted sql
-- changeset HALO:1764328988054 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_admin_info_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_admin_info_delete_log.sql:null:9c00c1404ef0a5888664162ecaa4dad5ac180b92:create

create or replace editionable synonym halo.mir_admin_info_delete_log for halodb.vw_mir_admin_info_delete_log;

