-- liquibase formatted sql
-- changeset HALO:1764328980341 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_task_notifications_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_task_notifications_load.sql:null:aae337e6ea721bdf8c7f57952861245124986b6d:create

create or replace editionable synonym halo.gom_wf_task_notifications_load for halodb.vw_gom_wf_task_notifications_load;

