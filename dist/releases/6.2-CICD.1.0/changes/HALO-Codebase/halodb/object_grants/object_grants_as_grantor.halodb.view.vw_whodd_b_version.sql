-- liquibase formatted sql
-- changeset HALODB:1764246601757 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_version.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_version.sql:null:0d40b67f949595484a1f2ae137a979f63c2ff2a2:create

grant delete on halodb.vw_whodd_b_version to halo;

grant insert on halodb.vw_whodd_b_version to halo;

grant select on halodb.vw_whodd_b_version to halo;

grant select on halodb.vw_whodd_b_version to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_version to halo;

