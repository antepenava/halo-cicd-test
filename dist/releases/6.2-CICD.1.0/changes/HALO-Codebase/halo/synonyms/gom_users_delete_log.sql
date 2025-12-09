-- liquibase formatted sql
-- changeset HALO:1764328979201 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_users_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_users_delete_log.sql:null:5ce1debcc5c15aad8e84e5aa7de3670067987086:create

create or replace editionable synonym halo.gom_users_delete_log for halodb.vw_gom_users_delete_log;

