-- liquibase formatted sql
-- changeset HALODB:1764246581913 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_child_list.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_child_list.sql:null:f411828f753245e7c7591df403f27012f9cf2b08:create

grant delete on halodb.vw_gom_process_child_list to halo;

grant insert on halodb.vw_gom_process_child_list to halo;

grant select on halodb.vw_gom_process_child_list to halo with grant option;

grant select on halodb.vw_gom_process_child_list to interface_datamart with grant option;

grant update on halodb.vw_gom_process_child_list to halo;

