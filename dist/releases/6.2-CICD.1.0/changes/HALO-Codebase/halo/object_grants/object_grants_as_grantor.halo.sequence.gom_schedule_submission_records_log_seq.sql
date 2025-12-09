-- liquibase formatted sql
-- changeset HALO:1764324645586 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_schedule_submission_records_log_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_schedule_submission_records_log_seq.sql:null:86f50d0fd5d2d6335e4393ca5eb7bb093a8b2653:create

grant alter on halo.gom_schedule_submission_records_log_seq to halodb;

grant select on halo.gom_schedule_submission_records_log_seq to halodb;

-- grant select on halo.gom_schedule_submission_records_log_seq to insiferoot;

