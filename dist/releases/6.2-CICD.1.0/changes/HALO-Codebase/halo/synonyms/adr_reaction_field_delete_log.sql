-- liquibase formatted sql
-- changeset HALO:1764328959358 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\adr_reaction_field_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/adr_reaction_field_delete_log.sql:null:364cf4458900473a25d026c39ae7592465ec43b2:create

create or replace editionable synonym halo.adr_reaction_field_delete_log for halodb.vw_adr_reaction_field_delete_log;

