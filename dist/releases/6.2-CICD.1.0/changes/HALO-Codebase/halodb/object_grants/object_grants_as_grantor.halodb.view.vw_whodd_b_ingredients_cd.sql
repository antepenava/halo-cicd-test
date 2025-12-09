-- liquibase formatted sql
-- changeset HALODB:1764246601416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_ingredients_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_ingredients_cd.sql:null:0a9b7b90e4847df241d01329d7673af6a6e203ac:create

grant delete on halodb.vw_whodd_b_ingredients_cd to halo;

grant insert on halodb.vw_whodd_b_ingredients_cd to halo;

grant select on halodb.vw_whodd_b_ingredients_cd to halo;

grant select on halodb.vw_whodd_b_ingredients_cd to interface_datamart;

grant update on halodb.vw_whodd_b_ingredients_cd to halo;

