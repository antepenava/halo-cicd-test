-- liquibase formatted sql
-- changeset HALODB:1764246603370 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_generic_names.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_whodd_crt_jp_generic_names.sql:null:27e77e6d68726d85314bc299165a39bcb1ef38bb:create

grant delete on halodb.vw_whodd_crt_jp_generic_names to halo;

grant insert on halodb.vw_whodd_crt_jp_generic_names to halo;

grant select on halodb.vw_whodd_crt_jp_generic_names to halo with grant option;

grant select on halodb.vw_whodd_crt_jp_generic_names to interface_datamart with grant option;

grant update on halodb.vw_whodd_crt_jp_generic_names to halo;

