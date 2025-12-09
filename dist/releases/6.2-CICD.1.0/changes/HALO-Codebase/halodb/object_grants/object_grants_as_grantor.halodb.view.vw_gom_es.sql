-- liquibase formatted sql
-- changeset HALODB:1764246579285 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_es.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_es.sql:null:998876bdf6488ebdc0ff0c3c8bdba9a50e170f28:create

grant delete on halodb.vw_gom_es to halo;

grant insert on halodb.vw_gom_es to halo;

grant select on halodb.vw_gom_es to halo with grant option;

grant select on halodb.vw_gom_es to interface_datamart with grant option;

grant update on halodb.vw_gom_es to halo;

