-- liquibase formatted sql
-- changeset HALODB:1764246584553 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_users_in_groups.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_users_in_groups.sql:null:c78537bac1404a93055476019626445cc3a4dcd7:create

grant delete on halodb.vw_gom_users_in_groups to halo;

grant insert on halodb.vw_gom_users_in_groups to halo;

grant select on halodb.vw_gom_users_in_groups to halo with grant option;

grant select on halodb.vw_gom_users_in_groups to interface_datamart with grant option;

grant update on halodb.vw_gom_users_in_groups to halo;

