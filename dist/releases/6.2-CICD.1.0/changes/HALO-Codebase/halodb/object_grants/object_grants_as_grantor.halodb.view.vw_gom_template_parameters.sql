-- liquibase formatted sql
-- changeset HALODB:1764246583841 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_template_parameters.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_template_parameters.sql:null:9adf018da320c2f09e5845940f5850c1e161e94b:create

grant delete on halodb.vw_gom_template_parameters to halo;

grant insert on halodb.vw_gom_template_parameters to halo;

grant select on halodb.vw_gom_template_parameters to halo with grant option;

grant select on halodb.vw_gom_template_parameters to interface_datamart with grant option;

grant update on halodb.vw_gom_template_parameters to halo;

