-- liquibase formatted sql
-- changeset HALO:1764324664646 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.seq_mpd_pi_pk.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.seq_mpd_pi_pk.sql:null:36e1dc542824f72975001a7f4b7a81033b00cdbb:create

grant alter on halo.seq_mpd_pi_pk to halodb;

grant select on halo.seq_mpd_pi_pk to halodb;

-- grant select on halo.seq_mpd_pi_pk to insiferoot;

