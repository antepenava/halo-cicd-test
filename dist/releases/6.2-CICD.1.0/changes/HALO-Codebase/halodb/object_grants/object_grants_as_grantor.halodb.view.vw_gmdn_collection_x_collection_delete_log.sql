-- liquibase formatted sql
-- changeset HALODB:1764246573280 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_collection_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_collection_x_collection_delete_log.sql:null:c16399c4d07ef903a26b8722967ee72c3bdd0d5d:create

grant delete on halodb.vw_gmdn_collection_x_collection_delete_log to halo;

grant insert on halodb.vw_gmdn_collection_x_collection_delete_log to halo;

grant select on halodb.vw_gmdn_collection_x_collection_delete_log to halo with grant option;

grant select on halodb.vw_gmdn_collection_x_collection_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gmdn_collection_x_collection_delete_log to halo;

