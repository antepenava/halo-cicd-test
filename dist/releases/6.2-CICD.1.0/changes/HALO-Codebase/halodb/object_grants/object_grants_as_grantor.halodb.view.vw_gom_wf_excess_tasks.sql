-- liquibase formatted sql
-- changeset HALODB:1764246584693 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_wf_excess_tasks.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_wf_excess_tasks.sql:null:d9c33853ec992f432cbc9ff8a8a88645905909f8:create

grant delete on halodb.vw_gom_wf_excess_tasks to halo;

grant insert on halodb.vw_gom_wf_excess_tasks to halo;

grant select on halodb.vw_gom_wf_excess_tasks to halo with grant option;

grant select on halodb.vw_gom_wf_excess_tasks to interface_datamart with grant option;

grant update on halodb.vw_gom_wf_excess_tasks to halo;

