-- liquibase formatted sql
-- changeset HALODB:1764246575816 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_device_case_cleanup_list.sql:null:080c6c8fdef51423efa71be3f7ebcf34f8786e19:create

grant delete on halodb.vw_gom_device_case_cleanup_list to halo;

grant insert on halodb.vw_gom_device_case_cleanup_list to halo;

grant select on halodb.vw_gom_device_case_cleanup_list to halo with grant option;

grant select on halodb.vw_gom_device_case_cleanup_list to interface_datamart with grant option;

grant update on halodb.vw_gom_device_case_cleanup_list to halo;

