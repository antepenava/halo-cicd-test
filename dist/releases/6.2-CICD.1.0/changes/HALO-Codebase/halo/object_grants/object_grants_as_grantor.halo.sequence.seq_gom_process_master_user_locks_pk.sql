-- liquibase formatted sql
-- changeset HALO:1764246143094 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_process_master_user_locks_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_process_master_user_locks_pk.sql:null:d16ae3581c8ceb69acc5e2ad8751b5ed6d49c8dd:create

grant select on halo.seq_gom_process_master_user_locks_pk to halodb;

