-- liquibase formatted sql
-- changeset HALODB:1764246601949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_ingredient.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_ingredient.sql:null:d66c1c03eb4baafc6beb60be70655bbb6ff3a0e6:create

grant delete on halodb.vw_whodd_c_ingredient to halo;

grant insert on halodb.vw_whodd_c_ingredient to halo;

grant select on halodb.vw_whodd_c_ingredient to halo with grant option;

grant select on halodb.vw_whodd_c_ingredient to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_ingredient to halo;

