-- liquibase formatted sql
-- changeset HALODB:1764246580675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_metadata_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_metadata_temp_audit.sql:null:6db2691f7c74110a75587475d8afe1386cc342c3:create

grant delete on halodb.vw_gom_lv_metadata_temp_audit to halo;

grant insert on halodb.vw_gom_lv_metadata_temp_audit to halo;

grant select on halodb.vw_gom_lv_metadata_temp_audit to halo with grant option;

grant select on halodb.vw_gom_lv_metadata_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_gom_lv_metadata_temp_audit to halo;

