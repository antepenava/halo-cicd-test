-- liquibase formatted sql
-- changeset HALODB:1764246575731 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_dev_similar_incidents.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_dev_similar_incidents.sql:null:5999038bee7699d2585bc169839e40ab1231ca12:create

grant delete on halodb.vw_gom_dev_similar_incidents to halo;

grant insert on halodb.vw_gom_dev_similar_incidents to halo;

grant select on halodb.vw_gom_dev_similar_incidents to halo with grant option;

grant select on halodb.vw_gom_dev_similar_incidents to interface_datamart with grant option;

grant update on halodb.vw_gom_dev_similar_incidents to halo;

