-- liquibase formatted sql
-- changeset HALO:1764324661171 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mir_other_countries_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mir_other_countries_pk.sql:null:5e49c3ed717e7e9433f8c3e4dcccf0fd451d0345:create

grant alter on halo.seq_mir_other_countries_pk to halodb;

grant select on halo.seq_mir_other_countries_pk to halodb;

-- grant select on halo.seq_mir_other_countries_pk to insiferoot;

