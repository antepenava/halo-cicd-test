-- liquibase formatted sql
-- changeset HALODB:1764246585124 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_tasks_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_tasks_load.sql:null:d1974fc958bb267716495b91eebd1a22e0610b98:create

grant delete on halodb.vw_gom_wf_tasks_load to halo;

grant insert on halodb.vw_gom_wf_tasks_load to halo;

grant select on halodb.vw_gom_wf_tasks_load to halo with grant option;

grant select on halodb.vw_gom_wf_tasks_load to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_tasks_load to halo;

