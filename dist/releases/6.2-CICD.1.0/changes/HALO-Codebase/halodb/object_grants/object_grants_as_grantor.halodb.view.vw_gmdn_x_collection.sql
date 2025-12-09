-- liquibase formatted sql
-- changeset HALODB:1764246573660 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_x_collection.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_x_collection.sql:null:cb570db5610c883a3387fe38c3d99330147762c0:create

grant delete on halodb.vw_gmdn_x_collection to halo;

grant insert on halodb.vw_gmdn_x_collection to halo;

grant select on halodb.vw_gmdn_x_collection to halo with grant option;

grant select on halodb.vw_gmdn_x_collection to interface_datamart with grant option;

grant update on halodb.vw_gmdn_x_collection to halo;

