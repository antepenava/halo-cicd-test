-- liquibase formatted sql
-- changeset HALO:1764324665408 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_st_atc_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_st_atc_pk.sql:null:21c6a1c11fac27d1d4c77309141eb90013480d02:create

grant alter on halo.seq_mpd_st_atc_pk to halodb;

grant select on halo.seq_mpd_st_atc_pk to halodb;

-- grant select on halo.seq_mpd_st_atc_pk to insiferoot;

