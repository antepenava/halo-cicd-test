-- liquibase formatted sql
-- changeset HALODB:1764246579950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_incident_attachment_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_incident_attachment_log.sql:null:06168fa9713e6f25fcf9e41ce4b3d41825bc5d58:create

grant delete on halodb.vw_gom_incident_attachment_log to halo;

grant insert on halodb.vw_gom_incident_attachment_log to halo;

grant select on halodb.vw_gom_incident_attachment_log to halo;

grant update on halodb.vw_gom_incident_attachment_log to halo;

