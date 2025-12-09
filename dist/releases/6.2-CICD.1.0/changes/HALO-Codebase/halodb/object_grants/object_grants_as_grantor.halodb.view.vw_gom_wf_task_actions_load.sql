-- liquibase formatted sql
-- changeset HALODB:1764246584848 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_task_actions_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_task_actions_load.sql:null:44a93dfb2e09506158fa65637d323a7d5d6f5703:create

grant delete on halodb.vw_gom_wf_task_actions_load to halo;

grant insert on halodb.vw_gom_wf_task_actions_load to halo;

grant select on halodb.vw_gom_wf_task_actions_load to halo with grant option;

grant select on halodb.vw_gom_wf_task_actions_load to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_task_actions_load to halo;

