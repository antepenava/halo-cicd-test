-- liquibase formatted sql
-- changeset HALODB:1764246590415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_full_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_full_delete_log.sql:null:3e580901bfdc78da2ca27a0efb4cf71a9671f83f:create

grant delete on halodb.vw_meddra_full_delete_log to halo;

grant insert on halodb.vw_meddra_full_delete_log to halo;

grant select on halodb.vw_meddra_full_delete_log to halo with grant option;

grant select on halodb.vw_meddra_full_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_full_delete_log to halo;

