-- liquibase formatted sql
-- changeset HALODB:1764325004476 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv.sql:null:639ea4242b45a1a97b20c052d08d3f8fdcc59bcf:create

grant delete on halodb.vw_gom_lv to halo;

grant insert on halodb.vw_gom_lv to halo;

grant select on halodb.vw_gom_lv to halo with grant option;

grant select on halodb.vw_gom_lv to interface_datamart with grant option;

-- grant select on halodb.vw_gom_lv to utplsql3;

grant update on halodb.vw_gom_lv to halo;

