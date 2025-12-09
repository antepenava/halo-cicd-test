-- liquibase formatted sql
-- changeset HALODB:1764246603413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_generic_names_cd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_generic_names_cd.sql:null:cbf1743abc91c34d51228ba4901b22b54d687508:create

grant delete on halodb.vw_whodd_crt_jp_generic_names_cd to halo;

grant insert on halodb.vw_whodd_crt_jp_generic_names_cd to halo;

grant select on halodb.vw_whodd_crt_jp_generic_names_cd to halo;

grant select on halodb.vw_whodd_crt_jp_generic_names_cd to interface_datamart;

grant update on halodb.vw_whodd_crt_jp_generic_names_cd to halo;

