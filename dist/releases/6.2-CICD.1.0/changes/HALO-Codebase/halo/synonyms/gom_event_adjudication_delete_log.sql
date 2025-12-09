-- liquibase formatted sql
-- changeset HALO:1764328970439 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_event_adjudication_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_event_adjudication_delete_log.sql:null:5881d63b3161337025b085d1244b2e1815fc3787:create

create or replace editionable synonym halo.gom_event_adjudication_delete_log for halodb.vw_gom_event_adjudication_delete_log;

