-- liquibase formatted sql
-- changeset HALODB:1764246580516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_load.sql:null:a67a214840e2710b771a937a43104e907f045e3f:create

grant delete on halodb.vw_gom_lv_load to halo;

grant insert on halodb.vw_gom_lv_load to halo;

grant select on halodb.vw_gom_lv_load to halo with grant option;

grant select on halodb.vw_gom_lv_load to interface_datamart with grant option;

grant update on halodb.vw_gom_lv_load to halo;

