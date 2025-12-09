-- liquibase formatted sql
-- changeset HALO:1764324661116 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_nca_ref_multi_dev_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_nca_ref_multi_dev_pk.sql:null:37316c0cc524e5e42bccf98d600fa5b314cb15f2:create

grant alter on halo.seq_mir_nca_ref_multi_dev_pk to halodb;

grant select on halo.seq_mir_nca_ref_multi_dev_pk to halodb;

-- grant select on halo.seq_mir_nca_ref_multi_dev_pk to insiferoot;

