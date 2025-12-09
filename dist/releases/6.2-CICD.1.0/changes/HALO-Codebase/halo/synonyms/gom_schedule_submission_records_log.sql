-- liquibase formatted sql
-- changeset HALO:1764328976986 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_schedule_submission_records_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_schedule_submission_records_log.sql:null:248691e0cb0748a518bd464058f6965e81a89569:create

create or replace editionable synonym halo.gom_schedule_submission_records_log for halodb.vw_gom_schedule_submission_records_log;

