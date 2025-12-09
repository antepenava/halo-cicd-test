-- liquibase formatted sql
-- changeset HALO:1764324644809 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_process_review_comments_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_process_review_comments_seq.sql:null:f76f64ae7a789cf0d34b5b0412861c13931a3b12:create

grant alter on halo.gom_process_review_comments_seq to halodb;

grant select on halo.gom_process_review_comments_seq to halodb;

-- grant select on halo.gom_process_review_comments_seq to insiferoot;

