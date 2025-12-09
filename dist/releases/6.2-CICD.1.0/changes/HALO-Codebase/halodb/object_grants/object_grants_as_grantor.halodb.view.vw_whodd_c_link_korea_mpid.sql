-- liquibase formatted sql
-- changeset HALODB:1764246602081 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_mpid.sql:null:f5269c0c2cea2e5488ed37bb45c7d1e473652809:create

grant delete on halodb.vw_whodd_c_link_korea_mpid to halo;

grant insert on halodb.vw_whodd_c_link_korea_mpid to halo;

grant select on halodb.vw_whodd_c_link_korea_mpid to halo with grant option;

grant select on halodb.vw_whodd_c_link_korea_mpid to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_link_korea_mpid to halo;

