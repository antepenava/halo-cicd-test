-- liquibase formatted sql
-- changeset HALODB:1764246602211 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_med_prod_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_med_prod_cd.sql:null:25a18993b8e601e8ff010c6c70d9b1bb2d19170d:create

grant delete on halodb.vw_whodd_c_med_prod_cd to halo;

grant insert on halodb.vw_whodd_c_med_prod_cd to halo;

grant select on halodb.vw_whodd_c_med_prod_cd to halo;

grant select on halodb.vw_whodd_c_med_prod_cd to interface_datamart;

grant update on halodb.vw_whodd_c_med_prod_cd to halo;

