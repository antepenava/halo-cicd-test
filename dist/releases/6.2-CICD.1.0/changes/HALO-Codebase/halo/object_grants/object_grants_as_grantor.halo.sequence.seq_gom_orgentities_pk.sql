-- liquibase formatted sql
-- changeset HALO:1764324653253 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_orgentities_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_orgentities_pk.sql:null:2640b11ac491770bacd8ecaadfd37e794fa46e9b:create

grant alter on halo.seq_gom_orgentities_pk to halodb;

grant select on halo.seq_gom_orgentities_pk to halodb;

-- grant select on halo.seq_gom_orgentities_pk to insiferoot;

