-- liquibase formatted sql
-- changeset HALO:1764246144494 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_wf_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_wf_pk.sql:null:cac77577a9031cc644a3a279b22d6652af495a6f:create

grant select on halo.seq_gom_wf_pk to halodb;

