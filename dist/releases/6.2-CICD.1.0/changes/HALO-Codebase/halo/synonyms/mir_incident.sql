-- liquibase formatted sql
-- changeset HALO:1764328990404 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_incident.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_incident.sql:null:c004fe77231f9a83014d80c9b552abb2bdceaf6c:create

create or replace editionable synonym halo.mir_incident for halodb.vw_mir_incident;

