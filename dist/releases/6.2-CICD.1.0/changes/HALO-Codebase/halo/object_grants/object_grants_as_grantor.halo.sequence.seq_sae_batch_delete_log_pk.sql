-- liquibase formatted sql
-- changeset HALO:1764246155254 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_sae_batch_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_sae_batch_delete_log_pk.sql:null:b8a2f2e64312dc5b02cf9f2a9409e25602f70656:create

grant select on halo.seq_sae_batch_delete_log_pk to halodb;

