-- liquibase formatted sql
-- changeset HALO:1764328980196 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_task_notifications.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_task_notifications.sql:null:0b778e9967ee42e9c11b093802c210caaed82737:create

create or replace editionable synonym halo.gom_wf_task_notifications for halodb.vw_gom_wf_task_notifications;

