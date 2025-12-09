-- liquibase formatted sql
-- changeset HALODB:1764246579994 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_incident_import_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_incident_import_log.sql:null:e3f5151034b4818657827b3c831d45e943b96397:create

grant delete on halodb.vw_gom_incident_import_log to halo;

grant insert on halodb.vw_gom_incident_import_log to halo;

grant select on halodb.vw_gom_incident_import_log to halo;

grant update on halodb.vw_gom_incident_import_log to halo;

