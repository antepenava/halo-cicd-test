-- liquibase formatted sql
-- changeset HALO:1764246155171 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_psr_batch_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_psr_batch_delete_log_pk.sql:null:5bd5b7d102e051def656b0490c267d8e0ed491bd:create

grant select on halo.seq_psr_batch_delete_log_pk to halodb;

