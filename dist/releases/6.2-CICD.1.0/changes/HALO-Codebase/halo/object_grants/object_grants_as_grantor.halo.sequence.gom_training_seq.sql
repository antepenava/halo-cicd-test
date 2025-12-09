-- liquibase formatted sql
-- changeset HALO:1764324646023 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_training_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_training_seq.sql:null:b85a96def139611ba7c9982bb4790c1ea4b332f7:create

grant alter on halo.gom_training_seq to halodb;

grant select on halo.gom_training_seq to halodb;

-- grant select on halo.gom_training_seq to insiferoot;

