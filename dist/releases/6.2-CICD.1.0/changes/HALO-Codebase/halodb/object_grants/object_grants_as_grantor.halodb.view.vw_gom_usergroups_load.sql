-- liquibase formatted sql
-- changeset HALODB:1764246584436 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_usergroups_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_usergroups_load.sql:null:b462756d98ab60764a5fb2a0932ab9166a8e5b6c:create

grant delete on halodb.vw_gom_usergroups_load to halo;

grant insert on halodb.vw_gom_usergroups_load to halo;

grant select on halodb.vw_gom_usergroups_load to halo with grant option;

grant select on halodb.vw_gom_usergroups_load to interface_datamart with grant option;

grant update on halodb.vw_gom_usergroups_load to halo;

