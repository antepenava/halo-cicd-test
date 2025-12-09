-- liquibase formatted sql
-- changeset HALO:1764324663078 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_field_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_field_pk.sql:null:589a67508507bdeb91ffbf9dad616a727c5225c2:create

grant alter on halo.seq_mpd_mp_field_pk to halodb;

grant select on halo.seq_mpd_mp_field_pk to halodb;

-- grant select on halo.seq_mpd_mp_field_pk to insiferoot;

