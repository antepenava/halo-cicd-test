-- liquibase formatted sql
-- changeset HALODB:1764246584767 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_task_actions.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_task_actions.sql:null:f906a9b7fce644e66f98067a35087574bf6a3aca:create

grant delete on halodb.vw_gom_wf_task_actions to halo;

grant insert on halodb.vw_gom_wf_task_actions to halo;

grant select on halodb.vw_gom_wf_task_actions to halo with grant option;

grant select on halodb.vw_gom_wf_task_actions to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_task_actions to halo;

