-- liquibase formatted sql
-- changeset HALO:1764328990626 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_initial_reporter_info_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_initial_reporter_info_delete_log.sql:null:f2327910731f0f5ab26e575daff6a74d9ee508d4:create

create or replace editionable synonym halo.mir_initial_reporter_info_delete_log for halodb.vw_mir_initial_reporter_info_delete_log;

