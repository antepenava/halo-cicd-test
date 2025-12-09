-- liquibase formatted sql
-- changeset HALO:1764246133703 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_halo_entities_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_halo_entities_seq.sql:null:5a15a8b8370b806630afe052ba210eb04c0c9b36:create

grant select on halo.gom_halo_entities_seq to halodb;

