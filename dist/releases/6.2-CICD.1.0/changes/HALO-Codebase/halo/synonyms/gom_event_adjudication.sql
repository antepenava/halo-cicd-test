-- liquibase formatted sql
-- changeset HALO:1764328970370 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_event_adjudication.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_event_adjudication.sql:null:c262af42e374e879e518b17415210a75c232622b:create

create or replace editionable synonym halo.gom_event_adjudication for halodb.vw_gom_event_adjudication;

