-- liquibase formatted sql
-- changeset HALO:1764324661924 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_reporter_details_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_reporter_details_pk.sql:null:6b5642adf415d4f289ed79efaa56b09eb0c6755c:create

grant alter on halo.seq_mir_reporter_details_pk to halodb;

grant select on halo.seq_mir_reporter_details_pk to halodb;

-- grant select on halo.seq_mir_reporter_details_pk to insiferoot;

