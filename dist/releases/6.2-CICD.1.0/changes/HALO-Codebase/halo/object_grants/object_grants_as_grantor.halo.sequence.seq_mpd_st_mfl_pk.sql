-- liquibase formatted sql
-- changeset HALO:1764324665518 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_st_mfl_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_st_mfl_pk.sql:null:b31c4341e38b31e5d05542ac460e69bc652ae15f:create

grant alter on halo.seq_mpd_st_mfl_pk to halodb;

grant select on halo.seq_mpd_st_mfl_pk to halodb;

-- grant select on halo.seq_mpd_st_mfl_pk to insiferoot;

