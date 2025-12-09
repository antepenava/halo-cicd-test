-- liquibase formatted sql
-- changeset HALO:1764324663171 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_group_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_group_pk.sql:null:0f784f8dce0eb6a1a575da43c605a22a5ded8576:create

grant alter on halo.seq_mpd_mp_group_pk to halodb;

grant select on halo.seq_mpd_mp_group_pk to halodb;

-- grant select on halo.seq_mpd_mp_group_pk to insiferoot;

