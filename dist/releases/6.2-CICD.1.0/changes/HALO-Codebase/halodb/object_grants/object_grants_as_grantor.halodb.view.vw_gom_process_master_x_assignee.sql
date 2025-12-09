-- liquibase formatted sql
-- changeset HALODB:1764246582408 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_assignee.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_assignee.sql:null:ffee85920e8cfc22d8223da35081f3fa9229b1c0:create

grant delete on halodb.vw_gom_process_master_x_assignee to halo;

grant insert on halodb.vw_gom_process_master_x_assignee to halo;

grant select on halodb.vw_gom_process_master_x_assignee to halo;

grant select on halodb.vw_gom_process_master_x_assignee to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_x_assignee to halo;

