-- liquibase formatted sql
-- changeset HALO:1764324666536 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_psr_approval_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_psr_approval_pk.sql:null:b6ee227afaac0302517ca0ddf4dd38934fcdcda0:create

grant alter on halo.seq_psr_approval_pk to halodb;

grant select on halo.seq_psr_approval_pk to halodb;

-- grant select on halo.seq_psr_approval_pk to insiferoot;

