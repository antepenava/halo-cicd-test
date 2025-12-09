-- liquibase formatted sql
-- changeset HALO:1764324665773 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_substance_attachment_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_substance_attachment_pk.sql:null:98b425585f2136fabfba943cbffc4f608d884ffc:create

grant alter on halo.seq_mpd_substance_attachment_pk to halodb;

grant select on halo.seq_mpd_substance_attachment_pk to halodb;

-- grant select on halo.seq_mpd_substance_attachment_pk to insiferoot;

