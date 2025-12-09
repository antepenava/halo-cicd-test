-- liquibase formatted sql
-- changeset HALODB:1764246602011 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_cas.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_c_link_korea_cas.sql:null:3491cf26af31358474568604377d28c2dccd02e0:create

grant delete on halodb.vw_whodd_c_link_korea_cas to halo;

grant insert on halodb.vw_whodd_c_link_korea_cas to halo;

grant select on halodb.vw_whodd_c_link_korea_cas to halo with grant option;

grant select on halodb.vw_whodd_c_link_korea_cas to interface_datamart with grant option;

grant update on halodb.vw_whodd_c_link_korea_cas to halo;

