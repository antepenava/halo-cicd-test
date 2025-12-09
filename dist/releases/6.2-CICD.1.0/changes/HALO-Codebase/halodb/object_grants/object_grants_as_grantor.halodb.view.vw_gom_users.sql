-- liquibase formatted sql
-- changeset HALODB:1764246584463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_users.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_users.sql:null:2b999eeffb50539032712332efda5a3868ddb734:create

grant delete on halodb.vw_gom_users to halo;

grant insert on halodb.vw_gom_users to halo;

grant select on halodb.vw_gom_users to halo with grant option;

grant select on halodb.vw_gom_users to interface_datamart with grant option;

grant update on halodb.vw_gom_users to halo;

