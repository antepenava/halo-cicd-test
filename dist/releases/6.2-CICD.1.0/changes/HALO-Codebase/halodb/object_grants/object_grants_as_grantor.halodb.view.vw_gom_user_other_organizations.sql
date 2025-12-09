-- liquibase formatted sql
-- changeset HALODB:1764246584227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_user_other_organizations.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_user_other_organizations.sql:null:a368d9786f6ed8f795df77e4b528bb08588eb4dc:create

grant delete on halodb.vw_gom_user_other_organizations to halo;

grant insert on halodb.vw_gom_user_other_organizations to halo;

grant select on halodb.vw_gom_user_other_organizations to halo with grant option;

grant select on halodb.vw_gom_user_other_organizations to interface_datamart with grant option;

grant update on halodb.vw_gom_user_other_organizations to halo;

