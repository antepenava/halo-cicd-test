-- liquibase formatted sql
-- changeset HALODB:1764246574463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_capa_x_task_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_capa_x_task_delete_log.sql:null:9dc5be848d22c5d8b620130c5d338ea4062544b4:create

grant delete on halodb.vw_gom_capa_x_task_delete_log to halo;

grant insert on halodb.vw_gom_capa_x_task_delete_log to halo;

grant select on halodb.vw_gom_capa_x_task_delete_log to halo with grant option;

grant select on halodb.vw_gom_capa_x_task_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_capa_x_task_delete_log to halo;

