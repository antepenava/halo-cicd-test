-- liquibase formatted sql
-- changeset HALO:1764324662859 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_message_result_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_message_result_pk.sql:null:7d100a340d941f5d1b1f29ca4e7cb470270a7274:create

grant alter on halo.seq_mpd_message_result_pk to halodb;

grant select on halo.seq_mpd_message_result_pk to halodb;

-- grant select on halo.seq_mpd_message_result_pk to insiferoot;

