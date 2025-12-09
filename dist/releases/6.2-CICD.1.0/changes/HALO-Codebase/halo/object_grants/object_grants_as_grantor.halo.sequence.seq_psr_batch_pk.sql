-- liquibase formatted sql
-- changeset HALO:1764324666627 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_psr_batch_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_psr_batch_pk.sql:null:70aced8bd6d372fab966386852aec7f5e093c687:create

grant alter on halo.seq_psr_batch_pk to halodb;

grant select on halo.seq_psr_batch_pk to halodb;

-- grant select on halo.seq_psr_batch_pk to insiferoot;

