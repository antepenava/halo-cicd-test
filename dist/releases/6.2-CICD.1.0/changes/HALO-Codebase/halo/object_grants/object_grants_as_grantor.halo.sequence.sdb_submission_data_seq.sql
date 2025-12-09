-- liquibase formatted sql
-- changeset HALO:1764324647248 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.sdb_submission_data_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.sdb_submission_data_seq.sql:null:2f36b5c6c62e45d847f5f6d12f4926045ee03d97:create

grant alter on halo.sdb_submission_data_seq to halodb;

grant select on halo.sdb_submission_data_seq to halodb;

-- grant select on halo.sdb_submission_data_seq to insiferoot;

