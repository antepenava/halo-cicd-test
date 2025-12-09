-- liquibase formatted sql
-- changeset HALODB:1764246601979 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_ingredient_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_ingredient_cd.sql:null:854f8152bfaebb0a73ae93453e1f96cf1dfd3d73:create

grant delete on halodb.vw_whodd_c_ingredient_cd to halo;

grant insert on halodb.vw_whodd_c_ingredient_cd to halo;

grant select on halodb.vw_whodd_c_ingredient_cd to halo;

grant select on halodb.vw_whodd_c_ingredient_cd to interface_datamart;

grant update on halodb.vw_whodd_c_ingredient_cd to halo;

