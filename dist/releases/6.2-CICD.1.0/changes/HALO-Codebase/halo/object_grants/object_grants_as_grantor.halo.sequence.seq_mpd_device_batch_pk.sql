-- liquibase formatted sql
-- changeset HALO:1764324662447 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_device_batch_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_device_batch_pk.sql:null:5b81d830c968c80aab90be036e97238103375931:create

grant alter on halo.seq_mpd_device_batch_pk to halodb;

grant select on halo.seq_mpd_device_batch_pk to halodb;

-- grant select on halo.seq_mpd_device_batch_pk to insiferoot;

