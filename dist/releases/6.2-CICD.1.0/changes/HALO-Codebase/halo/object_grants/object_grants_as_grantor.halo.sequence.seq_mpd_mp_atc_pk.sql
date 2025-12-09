-- liquibase formatted sql
-- changeset HALO:1764324662950 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_atc_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_atc_pk.sql:null:a07948364cc82e5958844e63d1e8f203ae308554:create

grant alter on halo.seq_mpd_mp_atc_pk to halodb;

grant select on halo.seq_mpd_mp_atc_pk to halodb;

-- grant select on halo.seq_mpd_mp_atc_pk to insiferoot;

