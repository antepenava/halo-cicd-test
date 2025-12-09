-- liquibase formatted sql
-- changeset HALO:1764324662773 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_message_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_message_pk.sql:null:f56894de852004feacdc4634ced14bf5cf973ea6:create

grant alter on halo.seq_mpd_message_pk to halodb;

grant select on halo.seq_mpd_message_pk to halodb;

-- grant select on halo.seq_mpd_message_pk to insiferoot;

