-- liquibase formatted sql
-- changeset HALODB:1764246585000 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_task_notifications_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_task_notifications_load.sql:null:7aab5f5cb07ea8528d1f137445b3c1ff0ebce065:create

grant delete on halodb.vw_gom_wf_task_notifications_load to halo;

grant insert on halodb.vw_gom_wf_task_notifications_load to halo;

grant select on halodb.vw_gom_wf_task_notifications_load to halo with grant option;

grant select on halodb.vw_gom_wf_task_notifications_load to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_task_notifications_load to halo;

