-- liquibase formatted sql
-- changeset HALODB:1764246601824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_atc_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_atc_cd.sql:null:f05b3ca590c07d8f6acc729a010624385129a12e:create

grant delete on halodb.vw_whodd_c_atc_cd to halo;

grant insert on halodb.vw_whodd_c_atc_cd to halo;

grant select on halodb.vw_whodd_c_atc_cd to halo;

grant select on halodb.vw_whodd_c_atc_cd to interface_datamart;

grant update on halodb.vw_whodd_c_atc_cd to halo;

