-- liquibase formatted sql
-- changeset HALODB:1764246601600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_link_korea_version.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_link_korea_version.sql:null:a3aad35694f380e8d9a30345879506e7b305c2c6:create

grant delete on halodb.vw_whodd_b_link_korea_version to halo;

grant insert on halodb.vw_whodd_b_link_korea_version to halo;

grant select on halodb.vw_whodd_b_link_korea_version to halo;

grant select on halodb.vw_whodd_b_link_korea_version to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_link_korea_version to halo;

