-- liquibase formatted sql
-- changeset HALO:1764328980271 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_task_notifications_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_task_notifications_delete_log.sql:null:283aded0de3c8d7c4cf0601ef807f837dff83897:create

create or replace editionable synonym halo.gom_wf_task_notifications_delete_log for halodb.vw_gom_wf_task_notifications_delete_log;

