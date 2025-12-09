-- liquibase formatted sql
-- changeset HALODB:1764246601528 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_link_korea_mpid.sql:null:854896c356883f56826c86476ee49fb4a365bf11:create

grant delete on halodb.vw_whodd_b_link_korea_mpid to halo;

grant insert on halodb.vw_whodd_b_link_korea_mpid to halo;

grant select on halodb.vw_whodd_b_link_korea_mpid to halo with grant option;

grant select on halodb.vw_whodd_b_link_korea_mpid to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_link_korea_mpid to halo;

