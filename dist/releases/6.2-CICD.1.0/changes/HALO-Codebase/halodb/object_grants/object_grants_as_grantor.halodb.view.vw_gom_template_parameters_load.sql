-- liquibase formatted sql
-- changeset HALODB:1764246583902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_template_parameters_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_template_parameters_load.sql:null:759de51e555ba2538fb6142b3540b1c70695c3ef:create

grant delete on halodb.vw_gom_template_parameters_load to halo;

grant insert on halodb.vw_gom_template_parameters_load to halo;

grant select on halodb.vw_gom_template_parameters_load to halo with grant option;

grant select on halodb.vw_gom_template_parameters_load to interface_datamart with grant option;

grant update on halodb.vw_gom_template_parameters_load to halo;

