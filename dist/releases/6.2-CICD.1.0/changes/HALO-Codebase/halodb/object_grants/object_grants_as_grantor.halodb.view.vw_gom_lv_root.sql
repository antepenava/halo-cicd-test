-- liquibase formatted sql
-- changeset HALODB:1764246580718 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_root.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_root.sql:null:3adf064e29878175f09d70a26ed3b9187ec7f0b8:create

grant delete on halodb.vw_gom_lv_root to halo;

grant insert on halodb.vw_gom_lv_root to halo;

grant select on halodb.vw_gom_lv_root to halo with grant option;

grant select on halodb.vw_gom_lv_root to interface_datamart with grant option;

grant update on halodb.vw_gom_lv_root to halo;

