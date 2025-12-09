-- liquibase formatted sql
-- changeset HALODB:1764246584346 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_user_widgets_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_user_widgets_delete_log.sql:null:5ede6ee914479af21b0ad7167da5de82c541bece:create

grant delete on halodb.vw_gom_user_widgets_delete_log to halo;

grant insert on halodb.vw_gom_user_widgets_delete_log to halo;

grant select on halodb.vw_gom_user_widgets_delete_log to halo with grant option;

grant select on halodb.vw_gom_user_widgets_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_user_widgets_delete_log to halo;

