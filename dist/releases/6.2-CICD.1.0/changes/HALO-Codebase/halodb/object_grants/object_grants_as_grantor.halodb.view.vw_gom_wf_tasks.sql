-- liquibase formatted sql
-- changeset HALODB:1764325009265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_tasks.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_tasks.sql:null:3fe530ffb92a23ebc40a4ee172df516502ba5099:create

grant delete on halodb.vw_gom_wf_tasks to halo;

grant insert on halodb.vw_gom_wf_tasks to halo;

grant select on halodb.vw_gom_wf_tasks to halo with grant option;

grant select on halodb.vw_gom_wf_tasks to interface_datamart with grant option;

-- grant select on halodb.vw_gom_wf_tasks to utplsql3;

grant update on halodb.vw_gom_wf_tasks to halo;

