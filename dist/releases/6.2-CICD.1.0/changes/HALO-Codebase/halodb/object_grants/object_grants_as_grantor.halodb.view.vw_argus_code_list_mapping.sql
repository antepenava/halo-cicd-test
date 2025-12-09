-- liquibase formatted sql
-- changeset HALODB:1764246572952 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_argus_code_list_mapping.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_argus_code_list_mapping.sql:null:ff479e6240be28ddc31ddd71122041876b1ecccf:create

grant delete on halodb.vw_argus_code_list_mapping to halo;

grant insert on halodb.vw_argus_code_list_mapping to halo;

grant select on halodb.vw_argus_code_list_mapping to halo with grant option;

grant select on halodb.vw_argus_code_list_mapping to interface_datamart with grant option;

grant update on halodb.vw_argus_code_list_mapping to halo;

