-- liquibase formatted sql
-- changeset HALO:1764328990487 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_incident_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_incident_delete_log.sql:null:41171ba62206dce9bcb62ee8b6edfbe655f6c000:create

create or replace editionable synonym halo.mir_incident_delete_log for halodb.vw_mir_incident_delete_log;

