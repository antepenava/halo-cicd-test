-- liquibase formatted sql
-- changeset HALODB:1764246595397 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_psr_id_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_psr_id_delete_log.sql:null:a574ca35e17b93f13e2e0d94864ed38070d58775:create

grant delete on halodb.vw_mir_psr_id_delete_log to halo;

grant insert on halodb.vw_mir_psr_id_delete_log to halo;

grant select on halodb.vw_mir_psr_id_delete_log to halo with grant option;

grant select on halodb.vw_mir_psr_id_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_psr_id_delete_log to halo;

