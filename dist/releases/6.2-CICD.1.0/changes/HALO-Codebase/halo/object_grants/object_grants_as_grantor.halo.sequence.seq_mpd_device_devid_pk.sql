-- liquibase formatted sql
-- changeset HALO:1764324662587 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_device_devid_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_device_devid_pk.sql:null:12f2edb9eb4c94e078ed056ea0ad7c48a911be01:create

grant alter on halo.seq_mpd_device_devid_pk to halodb;

grant select on halo.seq_mpd_device_devid_pk to halodb;

-- grant select on halo.seq_mpd_device_devid_pk to insiferoot;

