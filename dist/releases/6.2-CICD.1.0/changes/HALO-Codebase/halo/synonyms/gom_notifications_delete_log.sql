-- liquibase formatted sql
-- changeset HALO:1764328973345 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_notifications_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_notifications_delete_log.sql:null:52ecf24694d8ec8e3a8c1b388cab97b51f2b1125:create

create or replace editionable synonym halo.gom_notifications_delete_log for halodb.vw_gom_notifications_delete_log;

