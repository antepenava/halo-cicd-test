-- liquibase formatted sql
-- changeset HALODB:1764246584586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_users_in_groups_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_users_in_groups_delete_log.sql:null:701320719969b189c267a9e122f9e75e5530c2cb:create

grant delete on halodb.vw_gom_users_in_groups_delete_log to halo;

grant insert on halodb.vw_gom_users_in_groups_delete_log to halo;

grant select on halodb.vw_gom_users_in_groups_delete_log to halo with grant option;

grant select on halodb.vw_gom_users_in_groups_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_users_in_groups_delete_log to halo;

