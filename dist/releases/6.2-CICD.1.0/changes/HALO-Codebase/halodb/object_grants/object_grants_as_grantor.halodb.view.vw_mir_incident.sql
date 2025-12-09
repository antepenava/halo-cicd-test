-- liquibase formatted sql
-- changeset HALODB:1764246594337 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_incident.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_incident.sql:null:213bc28f76320b3384f6ac1e2c193ae5ae2774eb:create

grant delete on halodb.vw_mir_incident to halo;

grant insert on halodb.vw_mir_incident to halo;

grant select on halodb.vw_mir_incident to halo with grant option;

grant select on halodb.vw_mir_incident to interface_datamart with grant option;

grant update on halodb.vw_mir_incident to halo;

