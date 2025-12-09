-- liquibase formatted sql
-- changeset HALODB:1764246575774 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_similar_incidents_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_similar_incidents_delete_log.sql:null:8e952a9169a8874bb341db82658489801665f8d2:create

grant delete on halodb.vw_gom_dev_similar_incidents_delete_log to halo;

grant insert on halodb.vw_gom_dev_similar_incidents_delete_log to halo;

grant select on halodb.vw_gom_dev_similar_incidents_delete_log to halo;

grant select on halodb.vw_gom_dev_similar_incidents_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_similar_incidents_delete_log to halo;

