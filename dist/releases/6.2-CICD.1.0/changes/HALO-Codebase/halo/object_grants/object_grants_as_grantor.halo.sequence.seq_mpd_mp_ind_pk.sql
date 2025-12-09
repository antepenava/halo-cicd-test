-- liquibase formatted sql
-- changeset HALO:1764324663256 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_ind_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_ind_pk.sql:null:221cdaf7a42fa7b037314fcd316b8f89d46891fb:create

grant alter on halo.seq_mpd_mp_ind_pk to halodb;

grant select on halo.seq_mpd_mp_ind_pk to halodb;

-- grant select on halo.seq_mpd_mp_ind_pk to insiferoot;

