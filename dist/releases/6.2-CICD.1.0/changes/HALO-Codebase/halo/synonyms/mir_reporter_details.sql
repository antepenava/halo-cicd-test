-- liquibase formatted sql
-- changeset HALO:1764328992482 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_reporter_details.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_reporter_details.sql:null:92522b0ba885534070145becdd526df50ec371c8:create

create or replace editionable synonym halo.mir_reporter_details for halodb.vw_mir_reporter_details;

