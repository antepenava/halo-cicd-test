-- liquibase formatted sql
-- changeset HALO:1764324644038 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_master_metadata_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_master_metadata_seq.sql:null:43ffbec42f5256dd3152deb5d0cecd789024f019:create

grant alter on halo.gom_master_metadata_seq to halodb;

grant select on halo.gom_master_metadata_seq to halodb;

-- grant select on halo.gom_master_metadata_seq to insiferoot;

