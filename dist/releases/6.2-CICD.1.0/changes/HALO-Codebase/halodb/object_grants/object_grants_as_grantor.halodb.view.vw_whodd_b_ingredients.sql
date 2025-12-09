-- liquibase formatted sql
-- changeset HALODB:1764246601376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_ingredients.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_ingredients.sql:null:1177012efab61e17f2210fc87f16545b0c78b6d6:create

grant delete on halodb.vw_whodd_b_ingredients to halo;

grant insert on halodb.vw_whodd_b_ingredients to halo;

grant select on halodb.vw_whodd_b_ingredients to halo with grant option;

grant select on halodb.vw_whodd_b_ingredients to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_ingredients to halo;

