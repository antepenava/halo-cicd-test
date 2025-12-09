-- liquibase formatted sql
-- changeset HALODB:1764246583994 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_templates_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_templates_load.sql:null:7183c17004cdefa16c4ccc9ca601f5d0db4590fb:create

grant delete on halodb.vw_gom_templates_load to halo;

grant insert on halodb.vw_gom_templates_load to halo;

grant select on halodb.vw_gom_templates_load to halo with grant option;

grant select on halodb.vw_gom_templates_load to interface_datamart with grant option;

grant update on halodb.vw_gom_templates_load to halo;

