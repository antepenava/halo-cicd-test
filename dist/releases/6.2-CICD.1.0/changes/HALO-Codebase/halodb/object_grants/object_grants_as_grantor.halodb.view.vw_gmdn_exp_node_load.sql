-- liquibase formatted sql
-- changeset HALODB:1764246573497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_exp_node_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_exp_node_load.sql:null:ab39e899591f378e12d6d8008b833067245631a2:create

grant delete on halodb.vw_gmdn_exp_node_load to halo;

grant insert on halodb.vw_gmdn_exp_node_load to halo;

grant select on halodb.vw_gmdn_exp_node_load to halo with grant option;

grant select on halodb.vw_gmdn_exp_node_load to interface_datamart with grant option;

grant update on halodb.vw_gmdn_exp_node_load to halo;

