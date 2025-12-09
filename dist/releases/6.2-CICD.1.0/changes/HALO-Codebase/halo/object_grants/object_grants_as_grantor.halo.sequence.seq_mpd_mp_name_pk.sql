-- liquibase formatted sql
-- changeset HALO:1764324663540 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_name_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_name_pk.sql:null:4189ec67043b8d44560dffb41d1d93d066c79616:create

grant alter on halo.seq_mpd_mp_name_pk to halodb;

grant select on halo.seq_mpd_mp_name_pk to halodb;

-- grant select on halo.seq_mpd_mp_name_pk to insiferoot;

