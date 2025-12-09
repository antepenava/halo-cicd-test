-- liquibase formatted sql
-- changeset HALODB:1764246601887 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_countries_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_countries_cd.sql:null:cbebae664e9b30e2a0231f22916dee2b18fda9d7:create

grant delete on halodb.vw_whodd_c_countries_cd to halo;

grant insert on halodb.vw_whodd_c_countries_cd to halo;

grant select on halodb.vw_whodd_c_countries_cd to halo;

grant select on halodb.vw_whodd_c_countries_cd to interface_datamart;

grant update on halodb.vw_whodd_c_countries_cd to halo;

