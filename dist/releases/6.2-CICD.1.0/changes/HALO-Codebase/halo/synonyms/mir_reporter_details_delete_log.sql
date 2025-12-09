-- liquibase formatted sql
-- changeset HALO:1764328992551 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_reporter_details_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_reporter_details_delete_log.sql:null:588838bd2dc774de986c0f037eaaa3d0a1c90f89:create

create or replace editionable synonym halo.mir_reporter_details_delete_log for halodb.vw_mir_reporter_details_delete_log;

