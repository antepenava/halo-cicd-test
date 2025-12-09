-- liquibase formatted sql
-- changeset HALODB:1764246595688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_sae_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_sae_delete_log.sql:null:56496f007c1fc83968fbb66bac1aa966085ef0b4:create

grant delete on halodb.vw_mir_sae_delete_log to halo;

grant insert on halodb.vw_mir_sae_delete_log to halo;

grant select on halodb.vw_mir_sae_delete_log to halo with grant option;

grant select on halodb.vw_mir_sae_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_sae_delete_log to halo;

