-- liquibase formatted sql
-- changeset HALODB:1764246580556 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_metadata.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_metadata.sql:null:4239f22cb8ca6478927c00ab7002e25eacb20852:create

grant delete on halodb.vw_gom_lv_metadata to halo;

grant insert on halodb.vw_gom_lv_metadata to halo;

grant select on halodb.vw_gom_lv_metadata to halo with grant option;

grant select on halodb.vw_gom_lv_metadata to interface_datamart with grant option;

grant update on halodb.vw_gom_lv_metadata to halo;

