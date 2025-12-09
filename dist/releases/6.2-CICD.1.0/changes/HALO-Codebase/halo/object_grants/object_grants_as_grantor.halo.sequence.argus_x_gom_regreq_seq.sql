-- liquibase formatted sql
-- changeset HALO:1764324641063 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.argus_x_gom_regreq_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.argus_x_gom_regreq_seq.sql:null:5e59d9ab9d748f3d63dfd2935b1386365e0708cf:create

grant alter on halo.argus_x_gom_regreq_seq to halodb;

grant select on halo.argus_x_gom_regreq_seq to halodb;

-- grant select on halo.argus_x_gom_regreq_seq to insiferoot;

