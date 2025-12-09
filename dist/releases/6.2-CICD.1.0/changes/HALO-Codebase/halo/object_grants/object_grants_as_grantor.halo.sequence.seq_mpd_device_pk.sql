-- liquibase formatted sql
-- changeset HALO:1764324662641 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_device_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_device_pk.sql:null:bcc06f84daeff76fc734fb558f80573201097e55:create

grant alter on halo.seq_mpd_device_pk to halodb;

grant select on halo.seq_mpd_device_pk to halodb;

-- grant select on halo.seq_mpd_device_pk to insiferoot;

