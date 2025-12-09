-- liquibase formatted sql
-- changeset HALO:1764324662995 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_mp_attachment_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_mp_attachment_pk.sql:null:2eaaa05f0b3e2886fa73315bb6307a29a160be50:create

grant alter on halo.seq_mpd_mp_attachment_pk to halodb;

grant select on halo.seq_mpd_mp_attachment_pk to halodb;

-- grant select on halo.seq_mpd_mp_attachment_pk to insiferoot;

