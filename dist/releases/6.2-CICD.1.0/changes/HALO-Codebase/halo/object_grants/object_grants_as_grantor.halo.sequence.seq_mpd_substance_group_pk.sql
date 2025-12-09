-- liquibase formatted sql
-- changeset HALO:1764324665912 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_substance_group_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_substance_group_pk.sql:null:847c60f73d4182171163f507514e0d9fb664bfd0:create

grant alter on halo.seq_mpd_substance_group_pk to halodb;

grant select on halo.seq_mpd_substance_group_pk to halodb;

-- grant select on halo.seq_mpd_substance_group_pk to insiferoot;

