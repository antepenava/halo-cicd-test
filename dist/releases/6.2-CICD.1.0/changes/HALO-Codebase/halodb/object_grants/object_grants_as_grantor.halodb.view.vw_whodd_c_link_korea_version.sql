-- liquibase formatted sql
-- changeset HALODB:1764246602146 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_version.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_version.sql:null:3bd00f2b3d921593318185f3bded3f4fbcbc70eb:create

grant delete on halodb.vw_whodd_c_link_korea_version to halo;

grant insert on halodb.vw_whodd_c_link_korea_version to halo;

grant select on halodb.vw_whodd_c_link_korea_version to halo;

grant select on halodb.vw_whodd_c_link_korea_version to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_link_korea_version to halo;

