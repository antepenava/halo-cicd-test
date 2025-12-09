-- liquibase formatted sql
-- changeset HALODB:1764246584927 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_task_notifications.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_task_notifications.sql:null:ed4ef05d9256a8975de37eb0123867b26bbb4fd9:create

grant delete on halodb.vw_gom_wf_task_notifications to halo;

grant insert on halodb.vw_gom_wf_task_notifications to halo;

grant select on halodb.vw_gom_wf_task_notifications to halo with grant option;

grant select on halodb.vw_gom_wf_task_notifications to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_task_notifications to halo;

