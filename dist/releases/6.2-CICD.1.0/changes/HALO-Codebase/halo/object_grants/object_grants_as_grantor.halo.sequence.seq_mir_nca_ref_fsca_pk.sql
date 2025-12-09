-- liquibase formatted sql
-- changeset HALO:1764324661010 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_nca_ref_fsca_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_nca_ref_fsca_pk.sql:null:794aa60d5d6c5319fe51585782d6165f093922f3:create

grant alter on halo.seq_mir_nca_ref_fsca_pk to halodb;

grant select on halo.seq_mir_nca_ref_fsca_pk to halodb;

-- grant select on halo.seq_mir_nca_ref_fsca_pk to insiferoot;

