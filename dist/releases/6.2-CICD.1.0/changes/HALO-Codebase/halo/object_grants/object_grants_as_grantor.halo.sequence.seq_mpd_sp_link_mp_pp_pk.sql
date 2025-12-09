-- liquibase formatted sql
-- changeset HALO:1764324665036 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_sp_link_mp_pp_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_sp_link_mp_pp_pk.sql:null:7f89c261d8b2841f9bce2217a08f28614a64eb5d:create

grant alter on halo.seq_mpd_sp_link_mp_pp_pk to halodb;

grant select on halo.seq_mpd_sp_link_mp_pp_pk to halodb;

-- grant select on halo.seq_mpd_sp_link_mp_pp_pk to insiferoot;

