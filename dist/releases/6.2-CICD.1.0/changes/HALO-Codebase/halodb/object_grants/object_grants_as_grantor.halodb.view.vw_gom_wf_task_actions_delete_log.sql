-- liquibase formatted sql
-- changeset HALODB:1764246584807 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_task_actions_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_task_actions_delete_log.sql:null:a42563754cdbbf9853e1a639075710ef96f9da69:create

grant delete on halodb.vw_gom_wf_task_actions_delete_log to halo;

grant insert on halodb.vw_gom_wf_task_actions_delete_log to halo;

grant select on halodb.vw_gom_wf_task_actions_delete_log to halo with grant option;

grant select on halodb.vw_gom_wf_task_actions_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_task_actions_delete_log to halo;

