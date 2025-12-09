-- liquibase formatted sql
-- changeset HALODB:1764246573029 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_dimension_configuration.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_dimension_configuration.sql:null:1405107d186382e65427b5cfb7a898fd9f8c01a8:create

grant delete on halodb.vw_dimension_configuration to halo;

grant insert on halodb.vw_dimension_configuration to halo;

grant select on halodb.vw_dimension_configuration to halo with grant option;

grant select on halodb.vw_dimension_configuration to interface_datamart with grant option;

grant update on halodb.vw_dimension_configuration to halo;

