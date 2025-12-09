-- liquibase formatted sql
-- changeset HALODB:1764246582225 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_linked_records_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_linked_records_delete_log.sql:null:bd73fd21a926792017f0f170b5093e85c8b5176f:create

grant delete on halodb.vw_gom_process_master_linked_records_delete_log to halo;

grant insert on halodb.vw_gom_process_master_linked_records_delete_log to halo;

grant select on halodb.vw_gom_process_master_linked_records_delete_log to halo with grant option;

grant select on halodb.vw_gom_process_master_linked_records_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_linked_records_delete_log to halo;

