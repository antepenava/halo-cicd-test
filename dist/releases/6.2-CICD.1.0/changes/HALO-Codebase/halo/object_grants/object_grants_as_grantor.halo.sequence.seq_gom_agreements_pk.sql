-- liquibase formatted sql
-- changeset HALO:1764246138414 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_agreements_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_agreements_pk.sql:null:f48489ff47e184f7728e51ab83c032cfff426b3b:create

grant select on halo.seq_gom_agreements_pk to halodb;

