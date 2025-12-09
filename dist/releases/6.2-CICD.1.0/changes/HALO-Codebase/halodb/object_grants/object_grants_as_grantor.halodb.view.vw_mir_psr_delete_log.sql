-- liquibase formatted sql
-- changeset HALODB:1764246595307 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_psr_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_psr_delete_log.sql:null:a4dd1f1890da7dfb8d56620c21a396282209c37a:create

grant delete on halodb.vw_mir_psr_delete_log to halo;

grant insert on halodb.vw_mir_psr_delete_log to halo;

grant select on halodb.vw_mir_psr_delete_log to halo with grant option;

grant select on halodb.vw_mir_psr_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_psr_delete_log to halo;

