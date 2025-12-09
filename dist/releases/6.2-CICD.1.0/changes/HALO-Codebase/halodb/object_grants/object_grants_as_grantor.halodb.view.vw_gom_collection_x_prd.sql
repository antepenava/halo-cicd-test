-- liquibase formatted sql
-- changeset HALODB:1764246574547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd.sql:null:0ef99839e374abd895020ff03e2cf6d2a73b0b4b:create

grant delete on halodb.vw_gom_collection_x_prd to halo;

grant insert on halodb.vw_gom_collection_x_prd to halo;

grant select on halodb.vw_gom_collection_x_prd to halo;

grant select on halodb.vw_gom_collection_x_prd to interface_datamart with grant option;

grant update on halodb.vw_gom_collection_x_prd to halo;

