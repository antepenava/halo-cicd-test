-- liquibase formatted sql
-- changeset HALODB:1764246584376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_usergroups.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_usergroups.sql:null:6a8995516ab6401220573cf5f61e55bad579d3ee:create

grant delete on halodb.vw_gom_usergroups to halo;

grant insert on halodb.vw_gom_usergroups to halo;

grant select on halodb.vw_gom_usergroups to halo with grant option;

grant select on halodb.vw_gom_usergroups to interface_datamart with grant option;

grant update on halodb.vw_gom_usergroups to halo;

