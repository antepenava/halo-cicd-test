-- liquibase formatted sql
-- changeset HALO:1764328970500 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_event_listedness.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_event_listedness.sql:null:91c993842cf63f984a88e9526d1647a70a3065aa:create

create or replace editionable synonym halo.gom_event_listedness for halodb.vw_gom_event_listedness;

