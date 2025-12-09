-- liquibase formatted sql
-- changeset HALODB:1764246574590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd_cd.sql:null:d18b078b5a7dd0e0749e83711f217bae5db23838:create

grant delete on halodb.vw_gom_collection_x_prd_cd to halo;

grant insert on halodb.vw_gom_collection_x_prd_cd to halo;

grant select on halodb.vw_gom_collection_x_prd_cd to halo;

grant select on halodb.vw_gom_collection_x_prd_cd to interface_datamart;

grant update on halodb.vw_gom_collection_x_prd_cd to halo;

