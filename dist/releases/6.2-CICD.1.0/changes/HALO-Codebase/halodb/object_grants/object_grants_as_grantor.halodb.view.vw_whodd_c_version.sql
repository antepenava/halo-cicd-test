-- liquibase formatted sql
-- changeset HALODB:1764246603189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_version.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_version.sql:null:a442f5f9073e88fb4fa1420806285cff5dc5d357:create

grant delete on halodb.vw_whodd_c_version to halo;

grant insert on halodb.vw_whodd_c_version to halo;

grant select on halodb.vw_whodd_c_version to halo;

grant select on halodb.vw_whodd_c_version to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_version to halo;

