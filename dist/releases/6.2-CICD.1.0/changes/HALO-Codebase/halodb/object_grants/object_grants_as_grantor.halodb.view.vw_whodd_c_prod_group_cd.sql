-- liquibase formatted sql
-- changeset HALODB:1764246602497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_prod_group_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_prod_group_cd.sql:null:718cdc50b53f3c1926dd7ff49ba11e5d65ed99f1:create

grant delete on halodb.vw_whodd_c_prod_group_cd to halo;

grant insert on halodb.vw_whodd_c_prod_group_cd to halo;

grant select on halodb.vw_whodd_c_prod_group_cd to halo;

grant select on halodb.vw_whodd_c_prod_group_cd to interface_datamart;

grant update on halodb.vw_whodd_c_prod_group_cd to halo;

