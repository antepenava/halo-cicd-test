-- liquibase formatted sql
-- changeset HALO:1764324662202 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_similar_incidents_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_similar_incidents_pk.sql:null:4fdefe58ffbba9186f855e42522065cc2f3011e4:create

grant alter on halo.seq_mir_similar_incidents_pk to halodb;

grant select on halo.seq_mir_similar_incidents_pk to halodb;

-- grant select on halo.seq_mir_similar_incidents_pk to insiferoot;

