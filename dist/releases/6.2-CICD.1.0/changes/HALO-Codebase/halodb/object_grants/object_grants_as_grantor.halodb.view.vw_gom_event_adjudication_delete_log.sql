-- liquibase formatted sql
-- changeset HALODB:1764246579377 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_event_adjudication_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_event_adjudication_delete_log.sql:null:7b31f3b224e36fbfc39ac57643e4e95a799b1d0c:create

grant delete on halodb.vw_gom_event_adjudication_delete_log to halo;

grant insert on halodb.vw_gom_event_adjudication_delete_log to halo;

grant select on halodb.vw_gom_event_adjudication_delete_log to halo;

grant select on halodb.vw_gom_event_adjudication_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_event_adjudication_delete_log to halo;

