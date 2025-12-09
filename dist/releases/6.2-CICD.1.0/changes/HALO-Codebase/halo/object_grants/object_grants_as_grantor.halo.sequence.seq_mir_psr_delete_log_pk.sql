-- liquibase formatted sql
-- changeset HALO:1764246151428 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_psr_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_psr_delete_log_pk.sql:null:fb9b1b8b53da2a7964ab4a6dbaec9b65e08e538c:create

grant select on halo.seq_mir_psr_delete_log_pk to halodb;

