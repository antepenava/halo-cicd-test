-- liquibase formatted sql
-- changeset HALODB:1764246580636 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_metadata_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_metadata_load.sql:null:06c1803c805284147261ea27b8c47d18c44a0be3:create

grant delete on halodb.vw_gom_lv_metadata_load to halo;

grant insert on halodb.vw_gom_lv_metadata_load to halo;

grant select on halodb.vw_gom_lv_metadata_load to halo with grant option;

grant select on halodb.vw_gom_lv_metadata_load to interface_datamart with grant option;

grant update on halodb.vw_gom_lv_metadata_load to halo;

