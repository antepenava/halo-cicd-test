-- liquibase formatted sql
-- changeset HALO:1764324661829 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_psr_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_psr_pk.sql:null:22a9246920f4d7aa973aea002ecc0b2e3407e587:create

grant alter on halo.seq_mir_psr_pk to halodb;

grant select on halo.seq_mir_psr_pk to halodb;

-- grant select on halo.seq_mir_psr_pk to insiferoot;

