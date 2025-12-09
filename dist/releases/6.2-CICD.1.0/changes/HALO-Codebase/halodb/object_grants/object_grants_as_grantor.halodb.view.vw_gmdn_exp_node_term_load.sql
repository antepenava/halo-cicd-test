-- liquibase formatted sql
-- changeset HALODB:1764246573527 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_exp_node_term_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_exp_node_term_load.sql:null:b6253286b7f7935c19a02f9258f77e2949417a8d:create

grant delete on halodb.vw_gmdn_exp_node_term_load to halo;

grant insert on halodb.vw_gmdn_exp_node_term_load to halo;

grant select on halodb.vw_gmdn_exp_node_term_load to halo with grant option;

grant select on halodb.vw_gmdn_exp_node_term_load to interface_datamart with grant option;

grant update on halodb.vw_gmdn_exp_node_term_load to halo;

