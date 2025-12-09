-- liquibase formatted sql
-- changeset HALO:1764246143129 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_process_master_user_locks_released_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_process_master_user_locks_released_pk.sql:null:6fd417287315b596891ce683dc74dfca28ef717a:create

grant select on halo.seq_gom_process_master_user_locks_released_pk to halodb;

