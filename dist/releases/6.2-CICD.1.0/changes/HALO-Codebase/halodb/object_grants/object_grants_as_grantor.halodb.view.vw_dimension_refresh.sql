-- liquibase formatted sql
-- changeset HALODB:1764246573123 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_dimension_refresh.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_dimension_refresh.sql:null:d348f6260be9f60b293bafc24cdeca92d2ae326b:create

grant delete on halodb.vw_dimension_refresh to halo;

grant insert on halodb.vw_dimension_refresh to halo;

grant select on halodb.vw_dimension_refresh to halo with grant option;

grant select on halodb.vw_dimension_refresh to interface_datamart with grant option;

grant update on halodb.vw_dimension_refresh to halo;

