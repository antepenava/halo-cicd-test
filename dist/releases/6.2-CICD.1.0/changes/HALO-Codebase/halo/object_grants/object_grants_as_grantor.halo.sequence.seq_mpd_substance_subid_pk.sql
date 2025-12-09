-- liquibase formatted sql
-- changeset HALO:1764324666406 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_substance_subid_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_substance_subid_pk.sql:null:f3184fde83a64985335850bbed6bab042d101cf8:create

grant alter on halo.seq_mpd_substance_subid_pk to halodb;

grant select on halo.seq_mpd_substance_subid_pk to halodb;

-- grant select on halo.seq_mpd_substance_subid_pk to insiferoot;

