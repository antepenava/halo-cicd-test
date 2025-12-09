-- liquibase formatted sql
-- changeset HALO:1764324665173 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_sp_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_sp_pk.sql:null:f14c3a60ebfb918fe2846dcd72b22ce51686b9a3:create

grant alter on halo.seq_mpd_sp_pk to halodb;

grant select on halo.seq_mpd_sp_pk to halodb;

-- grant select on halo.seq_mpd_sp_pk to insiferoot;

