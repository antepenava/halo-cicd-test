-- liquibase formatted sql
-- changeset HALO:1764328973759 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_orgentity_x_orgentity_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_orgentity_x_orgentity_delete_log.sql:null:5a137f6fa1284ba0cf9273721d64fea53d35f250:create

create or replace editionable synonym halo.gom_orgentity_x_orgentity_delete_log for halodb.vw_gom_orgentity_x_orgentity_delete_log;

