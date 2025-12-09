-- liquibase formatted sql
-- changeset HALODB:1764246594293 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_fsca_delete_log.sql:null:d0650ceddeebeeb33ec8af92cb414d316d4cb7f7:create

grant delete on halodb.vw_mir_fsca_delete_log to halo;

grant insert on halodb.vw_mir_fsca_delete_log to halo;

grant select on halodb.vw_mir_fsca_delete_log to halo with grant option;

grant select on halodb.vw_mir_fsca_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_fsca_delete_log to halo;

