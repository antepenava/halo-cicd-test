-- liquibase formatted sql
-- changeset HALO:1764328971204 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_incident_attachment_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_incident_attachment_log.sql:null:9bc633a4f893d0f9757a56ff091f8c5e9ef148f1:create

create or replace editionable synonym halo.gom_incident_attachment_log for halodb.vw_gom_incident_attachment_log;

