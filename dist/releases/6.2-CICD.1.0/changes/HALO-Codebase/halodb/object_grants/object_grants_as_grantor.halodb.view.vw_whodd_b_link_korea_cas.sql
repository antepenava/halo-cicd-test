-- liquibase formatted sql
-- changeset HALODB:1764246601453 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_b_link_korea_cas.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_b_link_korea_cas.sql:null:3ea269b3b9d406ff977dffc4877c0d58498b5b2e:create

grant delete on halodb.vw_whodd_b_link_korea_cas to halo;

grant insert on halodb.vw_whodd_b_link_korea_cas to halo;

grant select on halodb.vw_whodd_b_link_korea_cas to halo with grant option;

grant select on halodb.vw_whodd_b_link_korea_cas to interface_datamart with grant option;

grant update on halodb.vw_whodd_b_link_korea_cas to halo;

