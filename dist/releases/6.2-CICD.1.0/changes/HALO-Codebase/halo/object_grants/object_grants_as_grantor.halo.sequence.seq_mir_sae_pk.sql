-- liquibase formatted sql
-- changeset HALO:1764324662015 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_sae_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_sae_pk.sql:null:c2a2918a788e03b5a13175560d07196af39e4ed6:create

grant alter on halo.seq_mir_sae_pk to halodb;

grant select on halo.seq_mir_sae_pk to halodb;

-- grant select on halo.seq_mir_sae_pk to insiferoot;

