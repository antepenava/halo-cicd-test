-- liquibase formatted sql
-- changeset HALODB:1764246599637 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_psr_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_psr_batch_delete_log.sql:null:bcffb67a91e070f91da9e6bd0d88471b859362e3:create

grant delete on halodb.vw_psr_batch_delete_log to halo;

grant insert on halodb.vw_psr_batch_delete_log to halo;

grant select on halodb.vw_psr_batch_delete_log to halo with grant option;

grant select on halodb.vw_psr_batch_delete_log to interface_datamart with grant option;

grant update on halodb.vw_psr_batch_delete_log to halo;

