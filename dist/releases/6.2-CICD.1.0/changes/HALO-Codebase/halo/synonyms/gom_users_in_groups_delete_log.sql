-- liquibase formatted sql
-- changeset HALO:1764328979548 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_users_in_groups_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_users_in_groups_delete_log.sql:null:0b8cedbf606f6ef1a707db6c1ac50ce78d4445ea:create

create or replace editionable synonym halo.gom_users_in_groups_delete_log for halodb.vw_gom_users_in_groups_delete_log;

