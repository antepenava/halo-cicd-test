-- liquibase formatted sql
-- changeset HALO:1764324664405 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_pi_link_device_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_pi_link_device_pk.sql:null:dc9a53a7d404b5448d953e4e5f47be868af1447d:create

grant alter on halo.seq_mpd_pi_link_device_pk to halodb;

grant select on halo.seq_mpd_pi_link_device_pk to halodb;

-- grant select on halo.seq_mpd_pi_link_device_pk to insiferoot;

