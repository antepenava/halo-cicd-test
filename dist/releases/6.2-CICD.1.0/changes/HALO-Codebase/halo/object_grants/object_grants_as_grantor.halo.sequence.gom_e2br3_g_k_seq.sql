-- liquibase formatted sql
-- changeset HALO:1764324643250 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_e2br3_g_k_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_e2br3_g_k_seq.sql:null:1eeac7d543eb523e6c7067268d248ab01a591d0d:create

grant alter on halo.gom_e2br3_g_k_seq to halodb;

grant select on halo.gom_e2br3_g_k_seq to halodb;

-- grant select on halo.gom_e2br3_g_k_seq to insiferoot;

