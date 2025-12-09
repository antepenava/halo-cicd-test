-- liquibase formatted sql
-- changeset HALODB:1764246584168 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_user_entities.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_user_entities.sql:null:bb02f7f3890f3a26cd0e915433c6af55e64acf2d:create

grant delete on halodb.vw_gom_user_entities to halo;

grant insert on halodb.vw_gom_user_entities to halo;

grant select on halodb.vw_gom_user_entities to halo with grant option;

grant select on halodb.vw_gom_user_entities to interface_datamart with grant option;

grant update on halodb.vw_gom_user_entities to halo;

