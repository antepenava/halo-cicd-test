-- liquibase formatted sql
-- changeset HALODB:1764246592856 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_admin_info_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_admin_info_delete_log.sql:null:3887ece9d35da347ac3b3b4b165b0d080ccaeb7d:create

grant delete on halodb.vw_mir_admin_info_delete_log to halo;

grant insert on halodb.vw_mir_admin_info_delete_log to halo;

grant select on halodb.vw_mir_admin_info_delete_log to halo with grant option;

grant select on halodb.vw_mir_admin_info_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_admin_info_delete_log to halo;

