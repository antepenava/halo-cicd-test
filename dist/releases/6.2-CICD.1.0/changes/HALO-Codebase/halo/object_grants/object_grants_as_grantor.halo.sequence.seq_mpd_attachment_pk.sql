-- liquibase formatted sql
-- changeset HALO:1764324662343 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_attachment_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_attachment_pk.sql:null:26692cf995a2b13a598e6487f03d72120820187f:create

grant alter on halo.seq_mpd_attachment_pk to halodb;

grant select on halo.seq_mpd_attachment_pk to halodb;

-- grant select on halo.seq_mpd_attachment_pk to insiferoot;

