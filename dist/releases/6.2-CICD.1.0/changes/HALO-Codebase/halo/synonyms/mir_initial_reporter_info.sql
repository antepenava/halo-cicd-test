-- liquibase formatted sql
-- changeset HALO:1764328990556 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_initial_reporter_info.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_initial_reporter_info.sql:null:be398484b2b15be580ad5a0c0d5784b9de4530dc:create

create or replace editionable synonym halo.mir_initial_reporter_info for halodb.vw_mir_initial_reporter_info;

