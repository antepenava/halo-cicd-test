-- liquibase formatted sql
-- changeset HALO:1764324641536 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_blobs_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_blobs_seq.sql:null:8261efd84d46eaac0879c7926b4550bdaa216b8a:create

grant alter on halo.gom_blobs_seq to halodb;

grant select on halo.gom_blobs_seq to halodb;

-- grant select on halo.gom_blobs_seq to insiferoot;

