-- liquibase formatted sql
-- changeset HALODB:1764246587368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf_x_collection.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf_x_collection.sql:null:3f83377aa322d5ca06889fbdd2385402c6fb4fca:create

grant delete on halodb.vw_imdrf_x_collection to halo;

grant insert on halodb.vw_imdrf_x_collection to halo;

grant select on halodb.vw_imdrf_x_collection to halo with grant option;

grant select on halodb.vw_imdrf_x_collection to interface_datamart with grant option;

grant update on halodb.vw_imdrf_x_collection to halo;

