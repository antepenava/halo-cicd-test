-- liquibase formatted sql
-- changeset HALODB:1764246582729 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_territory_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_territory_delete_log.sql:null:4f0fbb92f6a092db4212757f7f79cb2c4a6e994f:create

grant delete on halodb.vw_gom_process_master_x_territory_delete_log to halo;

grant insert on halodb.vw_gom_process_master_x_territory_delete_log to halo;

grant select on halodb.vw_gom_process_master_x_territory_delete_log to halo with grant option;

grant select on halodb.vw_gom_process_master_x_territory_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_x_territory_delete_log to halo;

