-- liquibase formatted sql
-- changeset HALO:1764324663840 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_ing_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_pp_ing_pk.sql:null:806644e2c5b5c74381deee36cbad63be226827bd:create

grant alter on halo.seq_mpd_mp_pp_ing_pk to halodb;

grant select on halo.seq_mpd_mp_pp_ing_pk to halodb;

-- grant select on halo.seq_mpd_mp_pp_ing_pk to insiferoot;

