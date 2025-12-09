-- liquibase formatted sql
-- changeset HALODB:1764246584313 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_user_widgets.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_user_widgets.sql:null:cb46eafce0e0055b303552aed53fd9786ea42161:create

grant delete on halodb.vw_gom_user_widgets to halo;

grant insert on halodb.vw_gom_user_widgets to halo;

grant select on halodb.vw_gom_user_widgets to halo with grant option;

grant select on halodb.vw_gom_user_widgets to interface_datamart with grant option;

grant update on halodb.vw_gom_user_widgets to halo;

