-- liquibase formatted sql
-- changeset HALODB:1764246603609 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_version.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_version.sql:null:fdee6d3c2311795552e0586c5944b336070026f2:create

grant delete on halodb.vw_whodd_crt_jp_version to halo;

grant insert on halodb.vw_whodd_crt_jp_version to halo;

grant select on halodb.vw_whodd_crt_jp_version to halo;

grant select on halodb.vw_whodd_crt_jp_version to interface_datamart with grant option;

grant update on halodb.vw_whodd_crt_jp_version to halo;

