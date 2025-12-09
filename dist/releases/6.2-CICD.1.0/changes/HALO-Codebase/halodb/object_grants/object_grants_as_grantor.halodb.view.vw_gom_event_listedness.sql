-- liquibase formatted sql
-- changeset HALODB:1764246579425 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_event_listedness.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_event_listedness.sql:null:960bc16ec93c28713853362da92300662df52c7a:create

grant delete on halodb.vw_gom_event_listedness to halo;

grant insert on halodb.vw_gom_event_listedness to halo;

grant select on halodb.vw_gom_event_listedness to halo with grant option;

grant select on halodb.vw_gom_event_listedness to interface_datamart with grant option;

grant update on halodb.vw_gom_event_listedness to halo;

