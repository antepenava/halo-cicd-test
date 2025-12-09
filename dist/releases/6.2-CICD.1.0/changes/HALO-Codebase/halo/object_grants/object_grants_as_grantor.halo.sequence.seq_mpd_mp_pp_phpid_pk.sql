-- liquibase formatted sql
-- changeset HALO:1764324663934 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_phpid_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_phpid_pk.sql:null:6f1f171d524139964385261fb26e9c38df2e5330:create

grant alter on halo.seq_mpd_mp_pp_phpid_pk to halodb;

grant select on halo.seq_mpd_mp_pp_phpid_pk to halodb;

-- grant select on halo.seq_mpd_mp_pp_phpid_pk to insiferoot;

