-- liquibase formatted sql
-- changeset HALO:1764328974916 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_user_locks_released.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_user_locks_released.sql:null:5047a9acb0377f93038844ad4ab8f065d158205f:create

create or replace editionable synonym halo.gom_process_master_user_locks_released for halodb.vw_gom_process_master_user_locks_released
;

