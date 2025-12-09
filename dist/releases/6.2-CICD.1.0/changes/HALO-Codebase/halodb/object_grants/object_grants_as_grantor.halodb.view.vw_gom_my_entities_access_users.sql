-- liquibase formatted sql
-- changeset HALODB:1764246581272 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_my_entities_access_users.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_my_entities_access_users.sql:null:366ab117cf4c5cba547d1aaa22b79cd19c9b97df:create

grant delete on halodb.vw_gom_my_entities_access_users to halo;

grant insert on halodb.vw_gom_my_entities_access_users to halo;

grant select on halodb.vw_gom_my_entities_access_users to halo with grant option;

grant select on halodb.vw_gom_my_entities_access_users to interface_datamart with grant option;

grant update on halodb.vw_gom_my_entities_access_users to halo;

