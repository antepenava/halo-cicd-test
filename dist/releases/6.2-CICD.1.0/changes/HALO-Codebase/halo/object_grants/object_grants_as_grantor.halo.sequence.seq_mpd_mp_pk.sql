-- liquibase formatted sql
-- changeset HALO:1764324663709 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_pk.sql:null:56a063e7ff35b22d56e34363263ec5fef01910f2:create

grant alter on halo.seq_mpd_mp_pk to halodb;

grant select on halo.seq_mpd_mp_pk to halodb;

-- grant select on halo.seq_mpd_mp_pk to insiferoot;

