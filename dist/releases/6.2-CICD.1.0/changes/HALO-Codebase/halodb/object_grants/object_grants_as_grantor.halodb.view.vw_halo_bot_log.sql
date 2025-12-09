-- liquibase formatted sql
-- changeset HALODB:1764246585427 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_halo_bot_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_halo_bot_log.sql:null:f9572d4b675ea6966af1440ed4e1929bae0b8a09:create

grant delete on halodb.vw_halo_bot_log to halo;

grant insert on halodb.vw_halo_bot_log to halo;

grant select on halodb.vw_halo_bot_log to halo with grant option;

grant select on halodb.vw_halo_bot_log to interface_datamart with grant option;

grant update on halodb.vw_halo_bot_log to halo;

