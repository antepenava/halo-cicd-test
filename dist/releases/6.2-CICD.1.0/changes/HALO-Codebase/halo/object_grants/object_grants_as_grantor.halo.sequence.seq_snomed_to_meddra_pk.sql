-- liquibase formatted sql
-- changeset HALO:1764246155369 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_snomed_to_meddra_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_snomed_to_meddra_pk.sql:null:65dd94fd7e8c72f533e6460711583701b67152e3:create

grant select on halo.seq_snomed_to_meddra_pk to halodb;

