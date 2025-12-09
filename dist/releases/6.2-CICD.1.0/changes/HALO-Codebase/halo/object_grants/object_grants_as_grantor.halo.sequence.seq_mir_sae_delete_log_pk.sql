-- liquibase formatted sql
-- changeset HALO:1764246151742 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_sae_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_sae_delete_log_pk.sql:null:2cc78db5a3a963133469cce8cb5c38be51a47b2e:create

grant select on halo.seq_mir_sae_delete_log_pk to halodb;

