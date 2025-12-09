-- liquibase formatted sql
-- changeset HALODB:1764246573694 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_x_collection_delete_log.sql:null:e255bc0a81707959adfff9ff856079869e28b649:create

grant delete on halodb.vw_gmdn_x_collection_delete_log to halo;

grant insert on halodb.vw_gmdn_x_collection_delete_log to halo;

grant select on halodb.vw_gmdn_x_collection_delete_log to halo with grant option;

grant select on halodb.vw_gmdn_x_collection_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gmdn_x_collection_delete_log to halo;

