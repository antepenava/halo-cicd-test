-- liquibase formatted sql
-- changeset HALO:1764324671987 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.trend_batch_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.trend_batch_seq.sql:null:6f95d49f84a04fadecaa6231f39ceb78488d9a01:create

grant alter on halo.trend_batch_seq to halodb;

grant select on halo.trend_batch_seq to halodb;

-- grant select on halo.trend_batch_seq to insiferoot;

