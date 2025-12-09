-- liquibase formatted sql
-- changeset HALODB:1764246579331 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_event_adjudication.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_event_adjudication.sql:null:70d2e87eeb177e35eaf9f77968b17447c191409d:create

grant delete on halodb.vw_gom_event_adjudication to halo;

grant insert on halodb.vw_gom_event_adjudication to halo;

grant select on halodb.vw_gom_event_adjudication to halo;

grant select on halodb.vw_gom_event_adjudication to interface_datamart with grant option;

grant update on halodb.vw_gom_event_adjudication to halo;

