-- liquibase formatted sql
-- changeset HALODB:1764246569148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.table.gom_usergroups_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.table.gom_usergroups_load.sql:null:95a18d86fe0367c086c8e58e1cd7f3ffd9149ca4:create

grant delete on halodb.gom_usergroups_load to halo;

grant insert on halodb.gom_usergroups_load to halo;

grant select on halodb.gom_usergroups_load to halo with grant option;

grant update on halodb.gom_usergroups_load to halo;

