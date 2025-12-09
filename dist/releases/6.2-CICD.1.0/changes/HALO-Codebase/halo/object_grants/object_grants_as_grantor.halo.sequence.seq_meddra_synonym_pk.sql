-- liquibase formatted sql
-- changeset HALO:1764324658564 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_meddra_synonym_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_meddra_synonym_pk.sql:null:e8f397ea9388350be72cf41f39975e04df976ac7:create

grant alter on halo.seq_meddra_synonym_pk to halodb;

grant select on halo.seq_meddra_synonym_pk to halodb;

-- grant select on halo.seq_meddra_synonym_pk to insiferoot;

