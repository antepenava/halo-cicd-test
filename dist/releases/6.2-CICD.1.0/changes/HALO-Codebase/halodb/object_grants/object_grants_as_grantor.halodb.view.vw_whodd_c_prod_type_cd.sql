-- liquibase formatted sql
-- changeset HALODB:1764246602555 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_prod_type_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_prod_type_cd.sql:null:ad1d45583fad58ef22c1a4a25c55b0a32c65b024:create

grant delete on halodb.vw_whodd_c_prod_type_cd to halo;

grant insert on halodb.vw_whodd_c_prod_type_cd to halo;

grant select on halodb.vw_whodd_c_prod_type_cd to halo;

grant select on halodb.vw_whodd_c_prod_type_cd to interface_datamart;

grant update on halodb.vw_whodd_c_prod_type_cd to halo;

