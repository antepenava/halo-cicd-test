-- liquibase formatted sql
-- changeset HALODB:1764246582361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_user_locks_released.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_user_locks_released.sql:null:8df5bbfa8d69a38726603eefb99051122524aba9:create

grant delete on halodb.vw_gom_process_master_user_locks_released to halo;

grant insert on halodb.vw_gom_process_master_user_locks_released to halo;

grant select on halodb.vw_gom_process_master_user_locks_released to halo with grant option;

grant select on halodb.vw_gom_process_master_user_locks_released to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_user_locks_released to halo;

