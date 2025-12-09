-- liquibase formatted sql
-- changeset HALODB:1764246584256 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_user_other_organizations_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_user_other_organizations_delete_log.sql:null:0ad761207723f9e7bdab7488bf66e292506a9d0d:create

grant delete on halodb.vw_gom_user_other_organizations_delete_log to halo;

grant insert on halodb.vw_gom_user_other_organizations_delete_log to halo;

grant select on halodb.vw_gom_user_other_organizations_delete_log to halo with grant option;

grant select on halodb.vw_gom_user_other_organizations_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_user_other_organizations_delete_log to halo;

