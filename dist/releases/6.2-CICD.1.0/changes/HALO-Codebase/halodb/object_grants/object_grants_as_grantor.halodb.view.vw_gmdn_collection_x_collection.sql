-- liquibase formatted sql
-- changeset HALODB:1764246573250 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_collection_x_collection.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_collection_x_collection.sql:null:625f687629767bfbd1b58dde60d1006118885a5b:create

grant delete on halodb.vw_gmdn_collection_x_collection to halo;

grant insert on halodb.vw_gmdn_collection_x_collection to halo;

grant select on halodb.vw_gmdn_collection_x_collection to halo with grant option;

grant select on halodb.vw_gmdn_collection_x_collection to interface_datamart with grant option;

grant update on halodb.vw_gmdn_collection_x_collection to halo;

