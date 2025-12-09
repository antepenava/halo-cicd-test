-- liquibase formatted sql
-- changeset HALO:1764328971274 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_incident_import_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_incident_import_log.sql:null:3435aa59dfae313e887eacc18e8627f6cbe7cb75:create

create or replace editionable synonym halo.gom_incident_import_log for halodb.vw_gom_incident_import_log;

