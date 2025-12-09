-- liquibase formatted sql
-- changeset HALO:1764324663460 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_mpt_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_mpt_pk.sql:null:597ed4e4ac12ea4d174694f6d2a5b6a68b03d522:create

grant alter on halo.seq_mpd_mp_mpt_pk to halodb;

grant select on halo.seq_mpd_mp_mpt_pk to halodb;

-- grant select on halo.seq_mpd_mp_mpt_pk to insiferoot;

