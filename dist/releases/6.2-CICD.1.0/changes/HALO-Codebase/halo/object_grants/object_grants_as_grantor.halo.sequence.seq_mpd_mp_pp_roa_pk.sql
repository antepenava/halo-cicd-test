-- liquibase formatted sql
-- changeset HALO:1764324664071 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_roa_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_roa_pk.sql:null:70ebc673183b8375062a1fd55ae7339852777b8c:create

grant alter on halo.seq_mpd_mp_pp_roa_pk to halodb;

grant select on halo.seq_mpd_mp_pp_roa_pk to halodb;

-- grant select on halo.seq_mpd_mp_pp_roa_pk to insiferoot;

