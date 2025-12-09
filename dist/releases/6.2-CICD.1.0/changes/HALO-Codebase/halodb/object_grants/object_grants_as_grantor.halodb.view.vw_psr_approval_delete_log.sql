-- liquibase formatted sql
-- changeset HALODB:1764246599571 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_psr_approval_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_psr_approval_delete_log.sql:null:8aabe11ce10ef5f800a7e3ff0c5349a79509b966:create

grant delete on halodb.vw_psr_approval_delete_log to halo;

grant insert on halodb.vw_psr_approval_delete_log to halo;

grant select on halodb.vw_psr_approval_delete_log to halo with grant option;

grant select on halodb.vw_psr_approval_delete_log to interface_datamart with grant option;

grant update on halodb.vw_psr_approval_delete_log to halo;

