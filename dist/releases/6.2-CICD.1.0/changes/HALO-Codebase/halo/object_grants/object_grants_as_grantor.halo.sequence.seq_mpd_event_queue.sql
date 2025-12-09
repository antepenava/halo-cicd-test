-- liquibase formatted sql
-- changeset HALO:1764246152386 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_event_queue.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_event_queue.sql:null:dc36d20fb8d74db59df5733c3e31b64acd4f5fc8:create

grant select on halo.seq_mpd_event_queue to halodb;

