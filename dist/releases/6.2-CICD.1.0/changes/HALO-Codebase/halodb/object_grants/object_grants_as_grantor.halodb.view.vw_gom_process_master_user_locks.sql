-- liquibase formatted sql
-- changeset HALODB:1764246582305 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_user_locks.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_user_locks.sql:null:51a78986375417569a64eb35c41d474cb2f3b0c2:create

grant delete on halodb.vw_gom_process_master_user_locks to halo;

grant insert on halodb.vw_gom_process_master_user_locks to halo;

grant select on halodb.vw_gom_process_master_user_locks to halo with grant option;

grant select on halodb.vw_gom_process_master_user_locks to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_user_locks to halo;

