-- liquibase formatted sql
-- changeset HALO:1764246148767 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_meddra_to_snomed_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_meddra_to_snomed_pk.sql:null:8b6bfb1f351f8ea4cb768e0a476158df7255e0b6:create

grant select on halo.seq_meddra_to_snomed_pk to halodb;

