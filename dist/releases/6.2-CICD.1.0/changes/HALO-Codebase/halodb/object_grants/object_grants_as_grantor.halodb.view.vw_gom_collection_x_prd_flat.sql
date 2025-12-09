-- liquibase formatted sql
-- changeset HALODB:1764246574675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd_flat.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd_flat.sql:null:318045d19162b251ebb4cd0b3dcd1b65e6cb2352:create

grant delete on halodb.vw_gom_collection_x_prd_flat to halo;

grant insert on halodb.vw_gom_collection_x_prd_flat to halo;

grant select on halodb.vw_gom_collection_x_prd_flat to halo;

grant select on halodb.vw_gom_collection_x_prd_flat to interface_datamart with grant option;

grant update on halodb.vw_gom_collection_x_prd_flat to halo;

