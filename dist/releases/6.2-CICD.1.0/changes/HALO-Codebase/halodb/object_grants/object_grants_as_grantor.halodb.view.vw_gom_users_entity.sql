-- liquibase formatted sql
-- changeset HALODB:1764246584519 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_users_entity.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_users_entity.sql:null:3de28d817a8c15f967d7dc6f2d25f68376fd8501:create

grant delete on halodb.vw_gom_users_entity to halo;

grant insert on halodb.vw_gom_users_entity to halo;

grant select on halodb.vw_gom_users_entity to halo with grant option;

grant select on halodb.vw_gom_users_entity to interface_datamart with grant option;

grant update on halodb.vw_gom_users_entity to halo;

