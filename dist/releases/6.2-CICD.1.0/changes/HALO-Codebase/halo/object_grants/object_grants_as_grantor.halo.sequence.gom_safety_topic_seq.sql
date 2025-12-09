-- liquibase formatted sql
-- changeset HALO:1764324645420 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_safety_topic_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_safety_topic_seq.sql:null:48973edaaae6099de3e46fdddb79a0f127026870:create

grant alter on halo.gom_safety_topic_seq to halodb;

grant select on halo.gom_safety_topic_seq to halodb;

-- grant select on halo.gom_safety_topic_seq to insiferoot;

