-- liquibase formatted sql
-- changeset HALODB:1764325009100 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_task_instance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_task_instance.sql:null:fd6171b2d3d3945f1c105c8410366cc650e34b42:create

grant delete on halodb.vw_gom_wf_task_instance to halo;

grant insert on halodb.vw_gom_wf_task_instance to halo;

grant select on halodb.vw_gom_wf_task_instance to halo with grant option;

grant select on halodb.vw_gom_wf_task_instance to interface_datamart with grant option;

-- grant select on halodb.vw_gom_wf_task_instance to utplsql3;

grant update on halodb.vw_gom_wf_task_instance to halo;

