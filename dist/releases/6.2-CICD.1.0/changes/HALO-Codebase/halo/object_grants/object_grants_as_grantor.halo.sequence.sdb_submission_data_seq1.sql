-- liquibase formatted sql
-- changeset HALO:1764324647301 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.sdb_submission_data_seq1.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.sdb_submission_data_seq1.sql:null:b071a18490ac64235889ca36b3d37c3dbc79502b:create

grant alter on halo.sdb_submission_data_seq1 to halodb;

grant select on halo.sdb_submission_data_seq1 to halodb;

-- grant select on halo.sdb_submission_data_seq1 to insiferoot;

