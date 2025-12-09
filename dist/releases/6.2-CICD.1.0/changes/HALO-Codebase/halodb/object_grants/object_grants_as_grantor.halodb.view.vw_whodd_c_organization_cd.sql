-- liquibase formatted sql
-- changeset HALODB:1764246602309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_organization_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_organization_cd.sql:null:6f5c2473885e3f1e33292be4089a0c82d3130ebe:create

grant delete on halodb.vw_whodd_c_organization_cd to halo;

grant insert on halodb.vw_whodd_c_organization_cd to halo;

grant select on halodb.vw_whodd_c_organization_cd to halo;

grant select on halodb.vw_whodd_c_organization_cd to interface_datamart;

grant update on halodb.vw_whodd_c_organization_cd to halo;

