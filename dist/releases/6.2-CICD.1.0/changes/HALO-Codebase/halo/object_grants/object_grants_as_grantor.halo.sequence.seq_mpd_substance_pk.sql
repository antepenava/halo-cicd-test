-- liquibase formatted sql
-- changeset HALO:1764324666241 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_substance_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_substance_pk.sql:null:6b3acdda594e6e63ef4b97a46d0b024e09a5831e:create

grant alter on halo.seq_mpd_substance_pk to halodb;

grant select on halo.seq_mpd_substance_pk to halodb;

-- grant select on halo.seq_mpd_substance_pk to insiferoot;

