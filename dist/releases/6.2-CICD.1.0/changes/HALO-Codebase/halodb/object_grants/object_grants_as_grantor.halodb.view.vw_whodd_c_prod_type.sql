-- liquibase formatted sql
-- changeset HALODB:1764246602525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_prod_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_prod_type.sql:null:2e483080df36c6f0449088c2f0c72b17b182c49f:create

grant delete on halodb.vw_whodd_c_prod_type to halo;

grant insert on halodb.vw_whodd_c_prod_type to halo;

grant select on halodb.vw_whodd_c_prod_type to halo with grant option;

grant select on halodb.vw_whodd_c_prod_type to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_prod_type to halo;

