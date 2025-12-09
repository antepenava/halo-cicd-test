-- liquibase formatted sql
-- changeset HALODB:1764246600792 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_tmp_json_import_prohalo.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_tmp_json_import_prohalo.sql:null:ec1383c00be33a32d8165f4825410bf3e43f5e5d:create

grant delete on halodb.vw_tmp_json_import_prohalo to halo;

grant insert on halodb.vw_tmp_json_import_prohalo to halo;

grant select on halodb.vw_tmp_json_import_prohalo to halo with grant option;

grant select on halodb.vw_tmp_json_import_prohalo to interface_datamart with grant option;

grant update on halodb.vw_tmp_json_import_prohalo to halo;

