-- liquibase formatted sql
-- changeset HALO:1764324649998 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_gom_dev_similar_incidents_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_gom_dev_similar_incidents_pk.sql:null:35fddead2a2aa847b0581c06b90c55f0de08c372:create

grant alter on halo.seq_gom_dev_similar_incidents_pk to halodb;

grant select on halo.seq_gom_dev_similar_incidents_pk to halodb;

-- grant select on halo.seq_gom_dev_similar_incidents_pk to insiferoot;

