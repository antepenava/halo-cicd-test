-- liquibase formatted sql
-- changeset HALODB:1764246593946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_info_distrib_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_info_distrib_delete_log.sql:null:6975af7ed2a5608f979e353800fc05e8ce749eeb:create

grant delete on halodb.vw_mir_device_info_distrib_delete_log to halo;

grant insert on halodb.vw_mir_device_info_distrib_delete_log to halo;

grant select on halodb.vw_mir_device_info_distrib_delete_log to halo with grant option;

grant select on halodb.vw_mir_device_info_distrib_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_device_info_distrib_delete_log to halo;

