-- liquibase formatted sql
-- changeset HALO:1764246142841 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_process_child_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_process_child_pk.sql:null:37a1cb5b6694a78e5f46d0654554b6ed689175e8:create

grant select on halo.seq_gom_process_child_pk to halodb;

