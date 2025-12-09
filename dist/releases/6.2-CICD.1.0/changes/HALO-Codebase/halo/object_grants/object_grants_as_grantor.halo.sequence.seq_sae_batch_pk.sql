-- liquibase formatted sql
-- changeset HALO:1764324666731 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_sae_batch_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_sae_batch_pk.sql:null:b35b75680dbe52f413256d6325cfdca624503bf1:create

grant alter on halo.seq_sae_batch_pk to halodb;

grant select on halo.seq_sae_batch_pk to halodb;

-- grant select on halo.seq_sae_batch_pk to insiferoot;

