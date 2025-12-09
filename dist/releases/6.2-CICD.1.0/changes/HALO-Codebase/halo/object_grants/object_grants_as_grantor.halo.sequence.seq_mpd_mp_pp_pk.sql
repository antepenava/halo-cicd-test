-- liquibase formatted sql
-- changeset HALO:1764324663984 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_pk.sql:null:4faa7bcc0df4f18d7a04cee5e9feecad0ef1affa:create

grant alter on halo.seq_mpd_mp_pp_pk to halodb;

grant select on halo.seq_mpd_mp_pp_pk to halodb;

-- grant select on halo.seq_mpd_mp_pp_pk to insiferoot;

